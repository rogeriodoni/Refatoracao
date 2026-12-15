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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv1.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1047 linhas total):

*-- Linhas 4 a 21:
4: *
5: * FASE 4/8 - Grid e Botoes CRUD (Page1): grd_4c_Lista (2 colunas: Codigo/
6: * Descricao), 5 botoes CRUD em cnt_4c_Botoes (Incluir/Visualizar/Alterar/
7: * Excluir/Buscar), cnt_4c_Saida/cmd_4c_Encerrar canonico (CLAUDE.md regra
8: * #10), CarregarLista() e AlternarPagina().
9: *
10: * FASE 5/8 - Campos Principais Page2 (parte 1/2): lbl_4c_Label1/
11: * txt_4c_Codigo (Say1/getCods do legado - cods char(2), Format="K!").
12: *
13: * FASE 6/8 - Campos Restantes Page2 (parte 2/2) e Lookups:
14: *   - lbl_4c_Label2/txt_4c_Descricao (Say2/getDescs do legado - descs
15: *     char(20), Format="K!", MaxLength do SCHEMA e nao do Width - regra #19);
16: *   - cmd_4c_Confirmar/cmd_4c_Cancelar em cnt_4c_BotoesAcao
17: *     (Grupo_Salva.Salva/Cancelar do legado), ligados por BINDEVENT aos
18: *     handlers BtnSalvarClick/BtnCancelarClick - o bind vai JUNTO com o
19: *     handler, nunca adiantado para fase futura;
20: *   - ExecutarProcurar() (msv_procurar do legado: busca por exemplo, pois
21: *     getCods tem plprocurar = .T. - o Buscar deste form NAO abre picker);

*-- Linhas 32 a 40:
32: *
33: * FASE 7/8 - Eventos Principais (Page1): BtnIncluirClick/BtnVisualizarClick/
34: *   BtnAlterarClick/BtnExcluirClick, ligados por BINDEVENT aos botoes
35: *   cmd_4c_Incluir/Visualizar/Alterar/Excluir em ConfigurarBotoesCrud (bind
36: *   junto com o handler, mesma regra da Fase 6). A chave lida da grade para
37: *   CarregarPorCodigo() eh cidchaves (PK tecnica), nao cods (chave de
38: *   negocio) - cursor_4c_Dados traz cidchaves mesmo sem Column ligada a ela.
39: *==============================================================================
40: 

*-- Linhas 110 a 129:
110: 
111:         WITH THIS.pgf_4c_Paginas
112:             .PageCount = 2
113:             .Top       = -29
114:             .Left      = 0
115:             .Width     = THIS.Width
116:             .Height    = THIS.Height + 29
117:             .Tabs      = .F.
118:             .Visible   = .T.
119: 
120:             .Page1.Caption   = "Lista"
121:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
122:             .Page1.BackColor = RGB(255, 255, 255)
123: 
124:             .Page2.Caption   = "Dados"
125:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
126:             .Page2.BackColor = RGB(255, 255, 255)
127:         ENDWITH
128: 
129:         THIS.ConfigurarPaginaLista()

*-- Linhas 142 a 182:
142:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
143: 
144:         *-- Container Cabecalho (cntSombra no legado)
145:         *-- Original: Pagina.Lista.cntSombra.Top=1. Com compensacao +29: Top=30 (arredondado p/ 31, padrao do projeto)
146:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
147:         WITH loc_oPagina.cnt_4c_Cabecalho
148:             .Top         = 31
149:             .Left        = 0
150:             .Width       = THIS.Width
151:             .Height      = 80
152:             .BackColor   = RGB(100, 100, 100)
153:             .BorderWidth = 0
154:             .Visible     = .T.
155:         ENDWITH
156: 
157:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
158:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
159:             .Caption   = THIS.Caption
160:             .Top       = 15
161:             .Left      = 10
162:             .Width     = 769
163:             .Height    = 40
164:             .FontName  = "Tahoma"
165:             .FontSize  = 16
166:             .FontBold  = .T.
167:             .ForeColor = RGB(0, 0, 0)
168:             .BackStyle = 0
169:             .AutoSize  = .F.
170:             .Visible   = .T.
171:         ENDWITH
172: 
173:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
174:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
175:             .Caption   = THIS.Caption
176:             .Top       = 18
177:             .Left      = 10
178:             .Width     = 769
179:             .Height    = 46
180:             .FontName  = "Tahoma"
181:             .FontSize  = 16
182:             .FontBold  = .T.

*-- Linhas 189 a 213:
189:         *-- Container Botoes CRUD (Grupo_op no legado) - CANONICO (CLAUDE.md regra #10 / layout padrao)
190:         loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
191:         WITH loc_oPagina.cnt_4c_Botoes
192:             .Top         = 29
193:             .Left        = 542
194:             .Width       = 390
195:             .Height      = 85
196:             .BackStyle   = 0
197:             .BorderWidth = 0
198:             .Visible     = .T.
199:         ENDWITH
200: 
201:         THIS.ConfigurarBotoesCrud(loc_oPagina.cnt_4c_Botoes)
202: 
203:         *-- Container Saida (Grupo_Saida no legado) - PADRAO CANONICO, PREVALECE SOBRE PILAR 1
204:         *-- (CLAUDE.md regra #10): Left=917, Width=90, Height=85; cmd_4c_Encerrar 75x75
205:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
206:         WITH loc_oPagina.cnt_4c_Saida
207:             .Top         = 29
208:             .Left        = 917
209:             .Width       = 90
210:             .Height      = 85
211:             .BackStyle   = 0
212:             .BorderWidth = 0
213:             .Visible     = .T.

*-- Linhas 221 a 230:
221:         loc_oPagina.grd_4c_Lista.ColumnCount = 2
222: 
223:         WITH loc_oPagina.grd_4c_Lista
224:             .Top               = 117
225:             .Left              = 26
226:             .Width             = 890
227:             .Height            = 498
228:             .FontName          = "Verdana"
229:             .FontSize          = 8
230:             .ForeColor         = RGB(90, 90, 90)

*-- Linhas 242 a 342:
242:             .Visible           = .T.
243: 
244:             .Column1.Width = 80
245:             .Column1.Header1.Caption = "C" + CHR(243) + "digo"
246: 
247:             .Column2.Width = 150
248:             .Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
249:         ENDWITH
250: 
251:         THIS.TornarControlesVisiveis(loc_oPagina)
252:     ENDPROC
253: 
254:     *===========================================================================
255:     * ConfigurarBotoesCrud - Cria os 5 botoes CRUD dentro do container
256:     * cnt_4c_Botoes (Grupo_op no legado). Layout canonico do framework
257:     * (docs/framework_frmcadastro_layout.md): Left 5/80/155/230/305, 75x75.
258:     * Click handlers serao vinculados na Fase 7.
259:     *===========================================================================
260:     PROTECTED PROCEDURE ConfigurarBotoesCrud(par_oContainer)
261:         par_oContainer.AddObject("cmd_4c_Incluir", "CommandButton")
262:         WITH par_oContainer.cmd_4c_Incluir
263:             .Top       = 5
264:             .Left      = 5
265:             .Width     = 75
266:             .Height    = 75
267:             .Caption   = "Incluir"
268:             .Picture   = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
269:         ENDWITH
270:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Incluir)
271:         BINDEVENT(par_oContainer.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
272: 
273:         par_oContainer.AddObject("cmd_4c_Visualizar", "CommandButton")
274:         WITH par_oContainer.cmd_4c_Visualizar
275:             .Top       = 5
276:             .Left      = 80
277:             .Width     = 75
278:             .Height    = 75
279:             .Caption   = "Visualizar"
280:             .Picture   = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
281:         ENDWITH
282:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Visualizar)
283:         BINDEVENT(par_oContainer.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
284: 
285:         par_oContainer.AddObject("cmd_4c_Alterar", "CommandButton")
286:         WITH par_oContainer.cmd_4c_Alterar
287:             .Top       = 5
288:             .Left      = 155
289:             .Width     = 75
290:             .Height    = 75
291:             .Caption   = "Alterar"
292:             .Picture   = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
293:         ENDWITH
294:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Alterar)
295:         BINDEVENT(par_oContainer.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
296: 
297:         par_oContainer.AddObject("cmd_4c_Excluir", "CommandButton")
298:         WITH par_oContainer.cmd_4c_Excluir
299:             .Top       = 5
300:             .Left      = 230
301:             .Width     = 75
302:             .Height    = 75
303:             .Caption   = "Excluir"
304:             .Picture   = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
305:         ENDWITH
306:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Excluir)
307:         BINDEVENT(par_oContainer.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
308: 
309:         par_oContainer.AddObject("cmd_4c_Buscar", "CommandButton")
310:         WITH par_oContainer.cmd_4c_Buscar
311:             .Top       = 5
312:             .Left      = 305
313:             .Width     = 75
314:             .Height    = 75
315:             .Caption   = "Buscar"
316:             .Picture   = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
317:         ENDWITH
318:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Buscar)
319:         BINDEVENT(par_oContainer.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
320:     ENDPROC
321: 
322:     *===========================================================================
323:     * ConfigurarBotaoEncerrar - Cria cmd_4c_Encerrar dentro de cnt_4c_Saida
324:     * (CLAUDE.md regra #10 - canonico, prevalece sobre o SCX legado)
325:     *===========================================================================
326:     PROTECTED PROCEDURE ConfigurarBotaoEncerrar(par_oContainer)
327:         par_oContainer.AddObject("cmd_4c_Encerrar", "CommandButton")
328:         WITH par_oContainer.cmd_4c_Encerrar
329:             .Top       = 5
330:             .Left      = 5
331:             .Width     = 75
332:             .Height    = 75
333:             .Caption   = "Encerrar"
334:             .Picture   = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
335:         ENDWITH
336:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Encerrar)
337:         BINDEVENT(par_oContainer.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
338:     ENDPROC
339: 
340:     *===========================================================================
341:     * AplicarEstiloBotaoCrud - Propriedades visuais comuns dos botoes CRUD
342:     * (docs/framework_frmcadastro_layout.md - "Propriedades comuns de TODOS

*-- Linhas 375 a 412:
375:         *-- Cabecalho cinza (identico ao da pagina Lista - regra #11)
376:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
377:         WITH loc_oPagina.cnt_4c_Cabecalho
378:             .Top           = 29
379:             .Left          = 0
380:             .Width         = THIS.Width
381:             .Height        = 80
382:             .BackColor     = RGB(100, 100, 100)
383:             .BorderWidth   = 0
384:             .SpecialEffect = 0
385:             .Visible       = .T.
386: 
387:             .AddObject("lbl_4c_Sombra", "Label")
388:             WITH .lbl_4c_Sombra
389:                 .Caption   = THIS.Caption
390:                 .Top       = 15
391:                 .Left      = 10
392:                 .Width     = THIS.Width
393:                 .Height    = 40
394:                 .FontName  = "Tahoma"
395:                 .FontSize  = 16
396:                 .FontBold  = .T.
397:                 .ForeColor = RGB(0, 0, 0)
398:                 .BackStyle = 0
399:                 .AutoSize  = .F.
400:                 .Visible   = .T.
401:             ENDWITH
402: 
403:             .AddObject("lbl_4c_Titulo", "Label")
404:             WITH .lbl_4c_Titulo
405:                 .Caption   = THIS.Caption
406:                 .Top       = 18
407:                 .Left      = 10
408:                 .Width     = THIS.Width
409:                 .Height    = 46
410:                 .FontName  = "Tahoma"
411:                 .FontSize  = 16
412:                 .FontBold  = .T.

*-- Linhas 419 a 431:
419: 
420:         *-- Say1: "Codigo :" (Top=141, Left=396 no legado; compensado +29 PageFrame)
421:         *-- classe say pura (sem Width/Alignment no dump) - Alignment=0 + Width que caiba o texto (regra #23)
422:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
423:         WITH loc_oPagina.lbl_4c_Label1
424:             .Caption   = "C" + CHR(243) + "digo :"
425:             .Top       = 170
426:             .Left      = 396
427:             .Width     = 45
428:             .Height    = 17
429:             .FontName  = "Tahoma"
430:             .FontSize  = 8
431:             .FontBold  = .F.

*-- Linhas 443 a 469:
443:             .Value         = ""
444:             .Format        = "K!"
445:             .MaxLength     = 2
446:             .Top           = 166
447:             .Left          = 443
448:             .Width         = 31
449:             .Height        = 24
450:             .FontName      = "Tahoma"
451:             .FontSize      = 8
452:             .ForeColor     = RGB(90, 90, 90)
453:             .BackColor     = RGB(255, 255, 255)
454:             .SpecialEffect = 1
455:             .Visible       = .T.
456:         ENDWITH
457: 
458:         *-- Say2: "Descricao :" (Top=167, Left=383 no legado; compensado +29 PageFrame)
459:         *-- classe say pura (sem Width/Alignment no dump) - Alignment=0 + Width que caiba o texto (regra #23)
460:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
461:         WITH loc_oPagina.lbl_4c_Label2
462:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
463:             .Top       = 196
464:             .Left      = 383
465:             .Width     = 58
466:             .Height    = 17
467:             .FontName  = "Tahoma"
468:             .FontSize  = 8
469:             .FontBold  = .F.

*-- Linhas 481 a 490:
481:             .Value         = ""
482:             .Format        = "K!"
483:             .MaxLength     = 20
484:             .Top           = 192
485:             .Left          = 443
486:             .Width         = 179
487:             .Height        = 24
488:             .FontName      = "Tahoma"
489:             .FontSize      = 8
490:             .ForeColor     = RGB(90, 90, 90)

*-- Linhas 497 a 506:
497:         *-- Padrao canonico do framework (ver framework_frmcadastro_layout.md): Top=33, Left=842
498:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
499:         WITH loc_oPagina.cnt_4c_BotoesAcao
500:             .Top         = 33
501:             .Left        = 842
502:             .Width       = 160
503:             .Height      = 85
504:             .BackStyle   = 1
505:             .BackColor   = RGB(255, 255, 255)
506:             .BorderWidth = 0

*-- Linhas 524 a 554:
524:     * inteiro - CREATEOBJECT devolve .F. e a tela nao abre.
525:     *===========================================================================
526:     PROTECTED PROCEDURE ConfigurarBotoesAcao(par_oContainer)
527:         par_oContainer.AddObject("cmd_4c_Confirmar", "CommandButton")
528:         WITH par_oContainer.cmd_4c_Confirmar
529:             .Top       = 5
530:             .Left      = 5
531:             .Width     = 75
532:             .Height    = 75
533:             .Caption   = "Confirmar"
534:             .Picture   = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
535:         ENDWITH
536:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Confirmar)
537:         BINDEVENT(par_oContainer.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
538: 
539:         par_oContainer.AddObject("cmd_4c_Cancelar", "CommandButton")
540:         WITH par_oContainer.cmd_4c_Cancelar
541:             .Top       = 5
542:             .Left      = 80
543:             .Width     = 75
544:             .Height    = 75
545:             .Caption   = "Encerrar"
546:             .Picture   = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
547:         ENDWITH
548:         THIS.AplicarEstiloBotaoCrud(par_oContainer.cmd_4c_Cancelar)
549:         BINDEVENT(par_oContainer.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
550:     ENDPROC
551: 
552:     *===========================================================================
553:     * CarregarLista - Carrega o Grid da Page1 (grd_4c_Lista) com os dados
554:     * de SigLcNv1BO.Buscar(). PUBLIC: chamado diretamente pelo harness de

*-- Linhas 572 a 581:
572:                     loc_oGrid.Column1.Width = 80
573:                     loc_oGrid.Column2.Width = 150
574: 
575:                     loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
576:                     loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
577: 
578:                     THIS.FormatarGridLista(loc_oGrid)
579: 
580:                     IF USED("cursor_4c_Dados")
581:                         GO TOP IN cursor_4c_Dados

*-- Linhas 984 a 997:
984:         loc_lPodeConfirmar = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
985: 
986:         IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
987:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
988:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lPodeConfirmar
989:             ENDIF
990: 
991:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
992:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
993:             ENDIF
994:         ENDIF
995:     ENDPROC
996: 
997:     *===========================================================================

*-- Linhas 1025 a 1037:
1025:                  loc_oPagina.txt_4c_Descricao.Enabled
1026:                 loc_oPagina.txt_4c_Descricao.SetFocus()
1027: 
1028:             CASE loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled
1029:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.SetFocus()
1030: 
1031:             OTHERWISE
1032:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.SetFocus()
1033:         ENDCASE
1034:     ENDPROC
1035: 
1036:     *===========================================================================
1037:     * Destroy - Libera referencia do Business Object


### BO (C:\4c\projeto\app\classes\SigLcNv1BO.prg):
*====================================================================
* SigLcNv1BO.prg
*
* Business Object para Cadastro de Base de Localizacao
* Tabela principal: SigLcNv1 (cidchaves PK Fortyus, cods chave de negocio)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv1BO AS BusinessBase

    *-- Propriedades da entidade (SigLcNv1)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cCods      = ""   && cods char(2)       - codigo
    this_cDescs     = ""   && descs char(20)     - descricao

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigLcNv1"
        THIS.this_cCampoChave = "cidchaves"
        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigLcNv1 para as
    * propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = NVL(cidchaves, "")
            THIS.this_cCods      = NVL(cods, "")
            THIS.this_cDescs     = NVL(descs, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
    * (SIGLCNV1.SCX):
    *   1) Codigo obrigatorio ("Codigo Invalido!!!")
    *   2) Descricao obrigatoria ("Descricao Invalida!!!")
    *   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
    *      (lcQuery "Select Cods From SigLcNv1 Where Cods = ...")
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cSQL, loc_nResultado
        loc_lValido = .T.

        IF EMPTY(ALLTRIM(THIS.this_cCods))
            THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescs))
            THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND THIS.this_lNovoRegistro
            TRY
                loc_cSQL = "SELECT Cods FROM SigLcNv1 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCods))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
                    THIS.this_cMensagemErro = "C" + CHR(243) + "digo J" + CHR(225) + " Cadastrado!!!"
                    loc_lValido = .F.
                ENDIF
            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message
                loc_lValido = .F.
            ENDTRY

            IF USED("cursor_4c_Duplicata")
                USE IN cursor_4c_Duplicata
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigLcNv1. Gera cidchaves via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cCidchaves = fUniqueIds()

            loc_cSQL = "INSERT INTO SigLcNv1 (cidchaves, cods, descs) VALUES (" + ;
                EscaparSQL(THIS.this_cCidchaves)      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCods))  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigLcNv1 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigLcNv1 SET" + ;
                " cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCods))  + "," + ;
                " descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE em SigLcNv1 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigLcNv1 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
    * Fiel ao legado (AddCursor sem filtro), ordenado por Cods (campo de
    * busca/procura - getCods.plprocurar = .T., msv_procurar faz
    * LocateCursor por Cods)
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv1"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria
    * (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv1" + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

