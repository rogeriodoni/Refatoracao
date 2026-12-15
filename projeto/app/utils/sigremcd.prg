*==============================================================================
* SIGREMCD.PRG - Motor de impressao Cross-Table (relatorio dinamico em FRX)
*
* Migrado de: C:\4install\FortyusMC\Fortyus\sigremcd.prg (task872, Erro872).
* Chamado por: classes\SIGREMCDBO.prg (Relatorio de Movimentacao de Conta
*   Diario), via:
*       DO sigremcd WITH par_cColuna, par_cTitulo, par_cSubTitulo, ;
*           par_cSaida, par_nMargem, par_cEmpresa, par_lDataInteira
*
*   O cursor CORRENTE no momento da chamada precisa ter EXATAMENTE 3 campos,
*   nesta ordem: 1) chave de linha (data), 2) chave de coluna (conta+op),
*   3) valor da celula - exatamente a estrutura de csMovimento no BO.
*
* Algoritmo original de Doug Hennig / Stonefield Systems Group Inc. (1996).
* O mesmo algoritmo generico ja foi portado uma vez neste projeto (utils\
* sigprnfx.prg, para a rotina legada SigPrNfx.PRG). As funcoes auxiliares
* AQUI usam o prefixo SigRemcd (SigRemcdCriarRelatorio, SigRemcdInsertField,
* SigRemcdGetCell, ...) para NUNCA colidir com as homonimas de sigprnfx.prg -
* FUNCTION/PROCEDURE soltas sao resolvidas GLOBALMENTE por nome assim que
* os dois arquivos estiverem carregados na mesma sessao (a ultima definicao
* carregada "vence" para todo bare-call seguinte do mesmo nome).
*
* IMPORTANTE - variaveis PRIVATE (nao LOCAL) com o NOME ORIGINAL do legado
* (pcHeader, paColumns, pnHPage, tnMargin, lcReport, ...): SigRemcdGetColumn/
* SigRemcdGetCell/SigRemcdNewPage/SigRemcdNewRow sao chamadas PELO PROPRIO
* MOTOR do REPORT FORM (texto da propriedade EXPR de cada campo do FRX) e so
* enxergam esse estado por escopo PRIVATE na pilha de chamadas - dentro de
* uma expressao de FRX nao existe "THIS.". Os nomes das variaveis foram
* mantidos identicos ao legado de proposito, para nao arriscar erro de
* transcricao na matematica de VPOS/HPOS (formula do legado se TRANSCREVE,
* nao se reescreve).
*
* O que MUDOU em relacao ao legado:
*   - Acentos em literal -> CHR() (regra #4 do CLAUDE.md).
*   - IsEmpty() -> EMPTY() nativo (sem depender do wrapper utils\isempty.prg).
*   - Isolamento de locale/REPORTBEHAVIOR e recriacao do menu apos PREVIEW
*     feitos aqui mesmo (mesmo tratamento inline que sigprnfx.prg ja usa -
*     nao ha "THIS." disponivel neste arquivo para chamar
*     RelatorioBase.ReportFormIsolado()).
*==============================================================================

LPARAMETERS tcColumn, tcHeader, tcSubHead, tcOutput, tnMargin, tcEmpresa, tlDataInt

PRIVATE lcKey, lcXTab, lcIndex, lcAlias, lcOutput, lnMargin, lcField1, ;
        lcField2, lcField3, lcTotals, lcReport, lnWidth1, lnWidth2, ;
        lnTotColumns, lnCurrSelect, lcCursor

*-- Estas variaveis sao PRIVATE porque sao usadas por outras rotinas (e pelo
*   motor do REPORT FORM, via SigRemcdGetColumn/SigRemcdGetCell/SigRemcdNewPage/
*   SigRemcdNewRow, ver cabecalho acima)
PRIVATE pcHeader, pcSubHead, pcColumn, paColumns, pnColsPerPage, ;
        pnTotalHPages, pcVertKey, plDoneVert, pnHPage, pcEmpresa

#DEFINE ccnMAX_COL_WIDTH 6
#DEFINE ccTOTALS        "TOTAL"

*-- Caso nao especifique a saida desejada para o relatorio, assume a saida
*   padrao (default = PREVIEW); caso especifique algo invalido, direciona
*   para um arquivo (usado por GerarExcel - saida ASCII delimitada)
DO CASE
CASE VARTYPE(tcOutput) <> "C" OR EMPTY(tcOutput) OR UPPER(tcOutput) == "PREVIEW"
    lcOutput = "PREVIEW"
CASE UPPER(tcOutput) == "PRINT"
    lcOutput = "TO PRINT PROMPT"
OTHERWISE
    lcOutput = "TO FILE " + tcOutput + " ASCII NOCONSOLE"
ENDCASE

pcHeader  = IIF(VARTYPE(tcHeader)  = "C", tcHeader,  "")
pcSubHead = IIF(VARTYPE(tcSubHead) = "C", tcSubHead,  "")
pcColumn  = IIF(VARTYPE(tcColumn)  = "C", tcColumn,  "")
lnMargin  = IIF(VARTYPE(tnMargin)  = "N", tnMargin,  0)
pcEmpresa = IIF(VARTYPE(tcEmpresa) = "C", tcEmpresa, "")

lcField1 = FIELD(1)
lcField2 = FIELD(2)
lcField3 = FIELD(3)
lcAlias  = ALIAS()

SELECT &lcField2 ;
  FROM (lcAlias) ;
 WHERE !EMPTY(&lcField2) ;
  INTO ARRAY paColumns ;
 GROUP BY 1

lnTotColumns = _TALLY + 1
DIMENSION paColumns[lnTotColumns]
paColumns[lnTotColumns] = ccTOTALS

*-- Cria um cursor para o cross-table porque precisa adicionar os registros
*   (ignora os registros com o primeiro campo em branco pois precisa que
*   exista um correspondente para executar o cross-table)
lnCurrSelect = SELECT()

SELECT 0
lcCursor = SigRemcdCriarAliasUnico()
lcXTab   = SigRemcdCriarAliasUnico()
SELECT &lcField1 AS DATAS, &lcField2, &lcField3, "1" AS SORT ;
    FROM (lcAlias) ;
    WHERE !EMPTY(&lcField1) ;
    INTO CURSOR (lcCursor)
USE (DBF(lcCursor)) AGAIN ALIAS (lcXTab) IN 0
USE IN (lcCursor)

*-- Criando os totais por linha do arquivo
lcTotals = SigRemcdCriarAliasUnico()
SELECT &lcField1, ccTOTALS AS &lcField2, SUM(&lcField3) AS &lcField3, "1" AS SORT ;
    FROM (lcAlias) ;
    WHERE !EMPTY(&lcField1) ;
    INTO CURSOR (lcTotals) ;
    GROUP BY 1, 2
SELECT (lcXTab)
APPEND FROM DBF(lcTotals)

*-- Adiciona uma linha em branco antes da linha de totais
INSERT INTO (lcXTab) (SORT) VALUES ("8")

*-- Criando os totais por coluna do arquivo
SELECT ccTOTALS AS &lcField1, &lcField2, SUM(&lcField3) AS &lcField3, "9" AS SORT ;
    FROM (lcXTab) ;
    INTO CURSOR (lcTotals) ;
    GROUP BY 1, 2
SELECT (lcXTab)
APPEND FROM DBF(lcTotals)
USE IN (lcTotals)

*-- Indexando a tabela pelas duas primeiras colunas
lcIndex = SYS(3) + ".IDX"
lcKey   = "SORT +" + lcField1 + "+" + lcField2
INDEX ON &lcKey TO (lcIndex) COMPACT

*-- Criando o FRX para ser usado pelo report. Definindo o numero de colunas
*   por pagina e o numero total de paginas horizontalmente utilizadas.
lcReport = SYS(3)

STORE 4.5 TO lnWidth1  && largura da primeira coluna
STORE 5.1 TO lnWidth2  && largura da segunda coluna em diante

pnColsPerPage = SigRemcdCriarRelatorio(lcReport, lnWidth1, ;
    MIN(lnWidth2, ccnMAX_COL_WIDTH), .F., ;
    IIF(lnWidth2 > ccnMAX_COL_WIDTH, 4, 3), lnMargin, tlDataInt)
pnTotalHPages = CEILING(lnTotColumns / pnColsPerPage)

pcVertKey  = ""
plDoneVert = .F.
pnHPage    = 1

COMPILE REPORT (lcReport)

*-- MIGRADO: isolamento de locale/REPORTBEHAVIOR (o app roda em REPORTBEHAVIOR
*   90/POINT ",") e restauracao garantida mesmo em erro (mesmo tratamento de
*   RelatorioBase.ReportFormIsolado(), feito aqui inline pois este arquivo
*   nao eh metodo de BO)
LOCAL loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig
loc_cPointOrig    = SET("POINT")
loc_cSepOrig      = SET("SEPARATOR")
loc_nBehaviorOrig = SET("REPORTBEHAVIOR")
TRY
    SET POINT TO "."
    SET SEPARATOR TO ","
    SET REPORTBEHAVIOR 80
    REPORT FORM (lcReport) &lcOutput
FINALLY
    SET POINT TO (loc_cPointOrig)
    SET SEPARATOR TO (loc_cSepOrig)
    SET REPORTBEHAVIOR (loc_nBehaviorOrig)
ENDTRY

USE
SELECT (lnCurrSelect)
ERASE (lcIndex)
ERASE (lcReport + ".FRX")
ERASE (lcReport + ".FRT")

*-- MIGRADO (Erro63): a toolbar do preview corrompe o _MSYSMENU - recria o menu
IF lcOutput == "PREVIEW"
    TRY
        SET SYSMENU TO DEFAULT
        RELEASE POPUP popArquivo, popCadastros, popMovimentos, popRelatorios, popFerramentas, popAjuda
        CriarMenuPrincipal()
    CATCH
        *-- CriarMenuPrincipal fora do escopo (teste automatizado) - silencioso
    ENDTRY
ENDIF

RETURN


*==============================================================================
* SigRemcdCriarRelatorio - Cria um relatorio (FRX) com paginacao horizontal
* par_tcReport     - nome do arquivo a ser criado
* par_tnWidth1     - largura da primeira coluna
* par_tnWidth2     - largura da segunda e das subsequentes colunas
* par_tlText       - .T. para saida em arquivo texto (nao usado internamente -
*                     mantido so para preservar a assinatura original)
* par_tnHeadHeight - altura dos cabecalhos de colunas
* par_tnMargin     - margem esquerda a ser utilizada
* par_tlDataInt    - imprime data inteira
* Retorno: o numero de colunas por pagina
*
* Usa PARAMETERS (nao LPARAMETERS) de proposito: tcReport/tnHeadHeight/
* tnMargin precisam continuar visiveis por escopo PRIVATE dentro de
* SigRemcdInserirCabecalho(), que eh chamada SEM parametros logo abaixo.
*==============================================================================
FUNCTION SigRemcdCriarRelatorio
    PARAMETERS tcReport, tnWidth1, tnWidth2, tlText, tnHeadHeight, tnMargin, tlDataInt

    PRIVATE lnCurrSelect, lcReport, lnRepWidth, lnHeader, lnDetail, ;
            lnHeaderBand, lnDetailBand, lnHPos, lnColumn, lcPicture, lnWidth
    PRIVATE pnVPosFactor, pnHFieldFactor, pnHTextFactor, pnHPosFactor, ;
            pnWFieldFactor, pnWTextFactor

    *-- Criando o report
    lnCurrSelect = SELECT()
    CREATE REPORT (tcReport) FROM (ALIAS())
    SELECT 0
    lcReport = SigRemcdCriarAliasUnico()
    USE (tcReport + ".FRX") ALIAS (lcReport) EXCLUSIVE
    ZAP

    pnVPosFactor   = 740.7407
    pnHFieldFactor = 740.7407
    pnHTextFactor  = 740.7407
    pnHPosFactor   = 1388.8889
    pnWFieldFactor = 1388.8889
    pnWTextFactor  = 1388.8889
    SELECT (lcReport)

    lnRepWidth   = 75
    lnHeader     = 8
    lnDetail     = lnHeader + tnHeadHeight + 4
    lnHeaderBand = 3
    lnDetailBand = 6

    *-- Insere o cabecalho do relatorio
    DO SigRemcdInserirCabecalho

    DO SigRemcdInsertLine WITH lcReport, lnDetailBand, 0, lnDetail + 1.8, tnMargin
    REPLACE SUPEXPR WITH "SORT = '9'", NOREPEAT WITH .T.

    *-- Coloca a primeira coluna da tabela na primeira coluna do relatorio
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, "pcColumn", tnWidth1, ;
        tnHeadHeight - 0.5, lnHeader + 4, tnMargin, "Left", .T., "", "", 3, 8

    LOCAL lcData
    lcData = IIF(tlDataInt, ;
        [Subs(evaluate(field(1)),7,2) + "/" + Subs(evaluate(field(1)),5,2) + "/" + Subs(evaluate(field(1)),1,4)], ;
        [Subs(evaluate(field(1)),5,2) + "/" + Subs(evaluate(field(1)),1,4)])

    DO SigRemcdInsertField ;
       WITH lcReport, ;
            lnDetailBand, ;
            [Iif(plDoneVert,"",Iif(Evaluate(field(1))="TOTAL" Or Empty(Evaluate(field(1))), Evaluate(field(1)),] + lcData + [))], ;
            tnWidth1, tnHeadHeight, lnDetail + 2.4, tnMargin

    lnHPos = tnMargin + tnWidth1 + 1

    *-- Coloca as colunas do relatorio
    lnColumn  = 1
    lcPicture = ["99999999.99"]
    DO WHILE lnHPos + tnWidth2 < lnRepWidth
        DO SigRemcdInsertField WITH lcReport, lnHeaderBand, ;
            'Iif(Not Empty(Subs(SigRemcdGetColumn(' + LTRIM(STR(lnColumn)) + ;
             '),1,10)) And Seek(Subs(SigRemcdGetColumn(' + LTRIM(STR(lnColumn)) + ;
             '),1,10), "cursor_4c_SigRemcdSigCdCli", "IClis"), cursor_4c_SigRemcdSigCdCli.RClis, SigRemcdGetColumn(' + LTRIM(STR(lnColumn)) + '))', ;
            tnWidth2 + 1, tnHeadHeight - 0.5, lnHeader + 4, lnHPos, "Right", .F., "", "", 3, 8

        DO SigRemcdInsertField WITH lcReport, lnDetailBand, "SigRemcdGetCell(" + LTRIM(STR(lnColumn)) + ")", ;
            tnWidth2 + 1, tnHeadHeight, lnDetail + 2.5, lnHPos, "Right", ;
            .F., "", lcPicture
        lnHPos   = lnHPos + tnWidth2 + 1
        lnColumn = lnColumn + 1
    ENDDO

    *-- Coloca um registro no final de cada linha
    DO SigRemcdInsertField WITH lcReport, lnDetailBand, "SigRemcdNewRow()", tnWidth2, 1, lnDetail, ;
        lnHPos, "Right", .F., ""

    *-- Atualiza a largura do relatorio em alguns registros existentes
    lnWidth = lnHPos - 1 - tnMargin
    REPLACE WIDTH WITH lnWidth * pnWFieldFactor FOR WIDTH = 0 AND ;
        OBJTYPE <> 9 AND OBJTYPE <> 21 AND OBJTYPE <> 18 AND OBJTYPE <> 1
    lnWidth = lnHPos - 1
    LOCATE FOR EXPR == ["P" + CHR(225) + "gina: "]
    REPLACE HPOS WITH (lnWidth - 7.6667) * pnHPosFactor
    LOCATE FOR EXPR == [Padl(Alltrim(Str(_pageno,4,0)),4,"0")]
    REPLACE HPOS WITH (lnWidth - 3) * pnHPosFactor

    *-- Coloca os registros de rodape
    DO SigRemcdInsertTrailer WITH lcReport
    IF "Visual" $ VERSION()
        DO SigRemcdInsertDE WITH lcReport
    ENDIF
    USE
    SELECT (lnCurrSelect)
    RETURN lnColumn - 1
ENDFUNC


*==============================================================================
* SigRemcdInserirCabecalho - Insere o cabecalho e as marcas das "bands"
* (faixas separadoras das secoes do report). Chamada SEM parametros a partir
* de SigRemcdCriarRelatorio() - ve lcReport/tnMargin/tnHeadHeight/lnDetail/
* lnHeaderBand/lnDetailBand/lnRepWidth por escopo PRIVATE na pilha.
*==============================================================================
FUNCTION SigRemcdInserirCabecalho
    DO SigRemcdInsertHeader WITH lcReport
    DO SigRemcdInsertBand   WITH lcReport, 1, "Page Header", lnDetail
    DO SigRemcdInsertBand   WITH lcReport, 2, "Detail",      lnDetail - 13
    DO SigRemcdInsertBand   WITH lcReport, 3, "Page Footer", lnDetail - 8

    *-- Inicializa uma nova pagina no relatorio
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, "SigRemcdNewPage()", 1, 1, 0, tnMargin

    *-- Insere linha acima da data/hora/empresa/pagina (#1)
    DO SigRemcdInsertLine WITH lcReport, lnHeaderBand, 0, 1, tnMargin

    *-- Insere a data do cabecalho
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, "date()", IIF(SET("CENTURY") = "ON", 8, 6), ;
        tnHeadHeight, 2, tnMargin, "", .T., "", "", 3, 10

    *-- Insere a hora do cabecalho
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, "Time()", 8, ;
        tnHeadHeight, 2, tnMargin + 6, "", .T., "", "", 3, 10

    *-- Insere o nome da empresa
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, "Alltrim(pcEmpresa)", 46, ;
        tnHeadHeight, 2, tnMargin + 14, "Center", .T., "C", ["@I"], 3, 10

    *-- Insere o numero da pagina no canto superior direito
    DO SigRemcdInsertText  WITH lcReport, lnHeaderBand, ["P" + CHR(225) + "gina: "], 4, ;
        tnHeadHeight, 2, tnMargin + (lnRepWidth - 15), "Left", "", 3, 10
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, [Padl(Alltrim(Str(_pageno,4,0)),4,"0")], 3, ;
        tnHeadHeight, 2, tnMargin + (lnRepWidth - 11), "Left", .T., "", "", 3, 10

    *-- Insere linha abaixo da data/empresa/pagina (#2)
    DO SigRemcdInsertLine WITH lcReport, lnHeaderBand, 0, 4.6, tnMargin

    *-- Insere o titulo do relatorio
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, [iif(type('pcHeader') = 'C', trim(pcHeader), '')], 0, ;
        tnHeadHeight, 5.5, tnMargin, "Center", .T., "C", ["@I"], 3, 14
    DO SigRemcdInsertField WITH lcReport, lnHeaderBand, [iif(type('pcSubHead') = 'C', trim(pcSubHead), '')], 0, ;
        tnHeadHeight - 0.5, 8.6, tnMargin, "Center", .T., "C", ["@I"], 3, 10

    *-- Insere linha acima dos cabecalhos das colunas (#3)
    DO SigRemcdInsertLine WITH lcReport, lnHeaderBand, 0, 11, tnMargin

    *-- Insere linha abaixo dos cabecalhos das colunas (#4)
    DO SigRemcdInsertLine WITH lcReport, lnHeaderBand, 0, 14, tnMargin

    *-- Insere linha no rodape (#5)
    DO SigRemcdInsertLine WITH lcReport, lnHeaderBand, 0, 23, tnMargin
    REPLACE SUPEXPR WITH "SORT # '9'", NOREPEAT WITH .T.
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertHeader - Insere o registro de configuracao de pagina do FRX
*==============================================================================
FUNCTION SigRemcdInsertHeader
    LPARAMETERS tcReport
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, OBJCODE, EXPR, VPOS, WIDTH, ;
             FONTFACE, FONTSIZE, RULER, GRID, GRIDV, GRIDH, ADDALIAS, CURPOS) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 1, 53, ;
             "ORIENTATION=1" + CHR(13) + CHR(10) + "PAPERSIZE=1", ;
             1, -1, "Arial", 8, 1, .T., 12, 12, .T., .T.)
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertTrailer - Insere o registro de rodape do FRX
*==============================================================================
FUNCTION SigRemcdInsertTrailer
    LPARAMETERS tcReport
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, VPOS, HPOS, HEIGHT, WIDTH, ;
             PENRED, FONTFACE, FONTSIZE) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 23, 16, 8, 12, 8, 4, "Arial", 8)
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertDE - Insere o Dataenvironment do FRX (necessario em VFP)
*==============================================================================
FUNCTION SigRemcdInsertDE
    LPARAMETERS tcReport
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, NAME, EXPR, TAG) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 25, "dataenvironment", ;
             'Name = "Dataenvironment"', ;
             "PROCEDURE Init" + CHR(13) + CHR(10) + ;
             'If WExist("Report Designer")' + CHR(13) + CHR(10) + ;
             '   Zoom Window "Report Designer" Max' + CHR(13) + CHR(10) + ;
             "EndIf" + CHR(13) + CHR(10) + ;
             "EndProc")
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertField - Insere um campo (objeto tipo 8) no FRX
*==============================================================================
FUNCTION SigRemcdInsertField
    LPARAMETERS tcReport, tnBand, tcExpression, tnWidth, tnHeight, tnVPos, ;
                tnHPos, tcAlign, tlStretch, tcStyle, tcPicture, ;
                tcEstilodaFonte, tcTamanhodaFonte
    LOCAL lnAlign
    DO CASE
        CASE VARTYPE(tcAlign) <> "C" OR EMPTY(tcAlign) OR tcAlign == "Left"
            lnAlign = 0
        CASE tcAlign == "Right"
            lnAlign = 1
        OTHERWISE
            lnAlign = 2
    ENDCASE
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, OBJCODE, EXPR, HEIGHT, WIDTH, ;
             VPOS, HPOS, PICTURE, STYLE, PENRED, PENGREEN, PENBLUE, FILLRED, ;
             FILLGREEN, FILLBLUE, MODE, TOP, RESETTOTAL, SUPRPCOL, FLOAT, ;
             STRETCH, OFFSET, SUPALWAYS, FONTFACE, FONTSIZE, FONTSTYLE, SPACING) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 8, 0, tcExpression, ;
             tnHeight * 740.7407, tnWidth * 1388.8889, ;
             (tnVPos * 740.7407) + ((tnBand - 1) * (10000.0000 / (12 * 18))), ;
             tnHPos * 1388.8889, ;
             IIF(EMPTY(tcPicture), "", tcPicture), ;
             IIF(EMPTY(tcStyle), "", tcStyle), ;
             -1, -1, -1, -1, -1, -1, 1, .F., 1, 3, .T., tlStretch, lnAlign, ;
             .T., "Arial", IIF(EMPTY(tcTamanhodaFonte), 8, tcTamanhodaFonte), ;
             IIF(EMPTY(tcEstilodaFonte), 0, tcEstilodaFonte), 0)
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertText - Insere um texto fixo (objeto tipo 5) no FRX
*==============================================================================
FUNCTION SigRemcdInsertText
    LPARAMETERS tcReport, tnBand, tcExpression, tnWidth, tnHeight, tnVPos, ;
                tnHPos, tcAlign, tcStyle, tcEstilodaFonte, tcTamanhodaFonte
    LOCAL lnAlign, lcStyle, lnWidth, lnVPos, lnHPos
    DO CASE
        CASE VARTYPE(tcAlign) <> "C" OR EMPTY(tcAlign) OR tcAlign == "Left"
            lnAlign = 0
        CASE tcAlign == "Right"
            lnAlign = 1
        OTHERWISE
            lnAlign = 2
    ENDCASE
    lcStyle = IIF(EMPTY(tcStyle), "", tcStyle)
    lnWidth = tnWidth * 1388.8889
    lnVPos  = tnVPos * 740.7407 + tnBand * (10000.0000 / (12 * 18))
    lnHPos  = tnHPos * 1388.8889
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, OBJCODE, EXPR, HEIGHT, WIDTH, ;
             VPOS, HPOS, STYLE, PENRED, PENGREEN, PENBLUE, FILLRED, ;
             FILLGREEN, FILLBLUE, MODE, TOP, RESETTOTAL, SUPRPCOL, STRETCH, ;
             OFFSET, SUPALWAYS, FONTFACE, FONTSIZE, FONTSTYLE) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 5, 0, tcExpression, ;
             tnHeight * 740.7407, lnWidth, lnVPos, lnHPos, lcStyle, ;
             -1, -1, -1, -1, -1, -1, 1, .T., 1, 3, .T., lnAlign, .T., ;
             "Arial", IIF(EMPTY(tcTamanhodaFonte), 8, tcTamanhodaFonte), ;
             IIF(EMPTY(tcEstilodaFonte), 0, tcEstilodaFonte))
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertBand - Insere uma marca de "band" (objeto tipo 9) no FRX
*==============================================================================
FUNCTION SigRemcdInsertBand
    LPARAMETERS tcReport, tnBand, tcBand, tnHeight
    LOCAL lnCode
    DO CASE
        CASE tcBand == "Page Header"
            lnCode = 1
        CASE tcBand == "Detail"
            lnCode = 4
        CASE tcBand == "Page Footer"
            lnCode = 7
        CASE tcBand == "Summary"
            lnCode = 8
    ENDCASE
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, OBJCODE, HEIGHT) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 9, lnCode, ;
             (tnHeight * 740.7407) + ((tnBand - 1) * (10000.0000 / (12 * 18))))
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdInsertLine - Insere uma linha (objeto tipo 6) no FRX
*==============================================================================
FUNCTION SigRemcdInsertLine
    LPARAMETERS tcReport, tnBand, tnWidth, tnVPos, tnHPos
    INSERT INTO (tcReport) ;
            (PLATFORM, UNIQUEID, OBJTYPE, OBJCODE, HEIGHT, WIDTH, VPOS, ;
             HPOS, FLOAT, PENSIZE, PENPAT, SUPALWAYS) ;
        VALUES ;
            ("WINDOWS", SYS(2015), 6, 0, (10000.0000 / (12 * 18)), ;
             tnWidth * 1388.8889, ;
             tnVPos * 740.7407 + (tnBand - 1) * (10000.0000 / (12 * 18)) + ;
                8 * (10000.0000 / (12 * 18)), ;
             tnHPos * 1388.8889, .T., 1, 8, .T.)
    RETURN
ENDFUNC


*==============================================================================
* SigRemcdCriarAliasUnico - Cria um alias de work area ainda nao utilizado
*==============================================================================
FUNCTION SigRemcdCriarAliasUnico
    LOCAL lcAliasNovo
    lcAliasNovo = SYS(2015)
    DO WHILE USED(lcAliasNovo)
        lcAliasNovo = SYS(2015)
    ENDDO
    RETURN lcAliasNovo
ENDFUNC


*==============================================================================
* SigRemcdGetColumn - UDF chamada pelos cabecalhos de coluna do FRX: devolve
* o cabecalho da coluna especificada a partir do array paColumns
* par_tnColumn - numero da coluna
*==============================================================================
FUNCTION SigRemcdGetColumn
    LPARAMETERS tnColumn
    LOCAL lnColumn
    lnColumn = pnHPage * pnColsPerPage + tnColumn
    RETURN IIF(lnColumn > ALEN(paColumns), "", paColumns[lnColumn])
ENDFUNC


*==============================================================================
* SigRemcdGetCell - UDF chamada por cada celula do FRX: devolve o valor da
* coluna especificada para a linha corrente
* par_tnColumn - numero da coluna
*==============================================================================
FUNCTION SigRemcdGetCell
    LPARAMETERS tnColumn
    LOCAL lnColumn, luReturn, lnRecno, lcXTab1, lcXTab2
    lnColumn = pnHPage * pnColsPerPage + tnColumn

    *-- Sem tal coluna ou ja terminou as paginas verticais: devolve vazio
    IF lnColumn > ALEN(paColumns) OR plDoneVert
        luReturn = ""
    ELSE
        *-- Guarda o ponteiro de registro corrente e pega os valores da
        *   linha e coluna atuais
        lnRecno = RECNO()
        lcXTab1 = EVALUATE(FIELD(1))
        lcXTab2 = paColumns[lnColumn]
        DO CASE
            *-- SORT "8" eh a linha em branco antes dos totais: devolve vazio
            CASE SORT == "8"
                luReturn = ""

            *-- Encontra o registro apropriado (totais ou normal) e pega o
            *   valor da sua celula
            CASE SEEK(IIF(TRIM(lcXTab1) == ccTOTALS, "9", "1") + lcXTab1 + lcXTab2)
                luReturn = EVALUATE(FIELD(3))

            *-- Nao encontrou registro apropriado: usa 0 e volta ao registro anterior
            OTHERWISE
                luReturn = 0
                GO lnRecno
        ENDCASE
    ENDIF
    RETURN luReturn
ENDFUNC


*==============================================================================
* SigRemcdNewPage - UDF chamada pelo FRX para tratar uma nova pagina
*==============================================================================
FUNCTION SigRemcdNewPage
    pnHPage    = ((_PAGENO - 1) % pnTotalHPages)
    plDoneVert = .F.
    IF pnHPage = 0
        pcVertKey = EVALUATE(KEY(VAL(SYS(21))))
    ELSE
        SEEK pcVertKey
    ENDIF
    RETURN ""
ENDFUNC


*==============================================================================
* SigRemcdNewRow - UDF chamada pelo FRX para tratar o fim de uma linha
*==============================================================================
FUNCTION SigRemcdNewRow
    LOCAL lcField, lcValue
    lcField = FIELD(1)
    lcValue = EVALUATE(lcField)
    SCAN WHILE &lcField = lcValue
    ENDSCAN
    IF EOF() AND pnHPage + 1 < pnTotalHPages
        plDoneVert = .T.
        SEEK pcVertKey
    ELSE
        SKIP -1
    ENDIF
    RETURN ""
ENDFUNC
