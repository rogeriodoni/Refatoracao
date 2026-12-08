*==============================================================================
* Programa:			SigReMcd
* Utilização:		Imprime Um Relatório Horizontal (Executa um Cross-Table)
* Parâmetros:		tcColumn  - Cabeçalho da Primeira Coluna
*					tcHeader  - Cabeçalho do Relatório
*					tcOutput  - Formato da Saída (Default = 'PREVIEW')
*					tnMargin  - Margem Esquerda do Relatório (Default = 0)
*					tcEmpresa - Particularidade dos Relatórios que Recebe o
*								Nome da Empresa Para Colocar No Topo Do Relatório
*					tlDataInt - Imprimir Data Inteira
*==============================================================================

Paramet tcColumn, ;
		tcHeader, ;
		tcSubHead,;
		tcOutput, ;
		tnMargin, ;
		tcEmpresa,;
		tlDataInt

Private lcKey, ;
		lcXTab, ;
		lcIndex, ;
		lcAlias, ;
		lcOutput, ;
		lnMargin, ;
		lcField1, ;
		lcField2, ;
		lcField3, ;
		lcTotals, ;
		lcReport, ;
		lnWidth1, ;
		lnWidth2, ;
		lnCurrAscii, ;
		lnTotColumns, ;
		lnCurrSelect

* Estas Variáveis Foram Declaradas Como PRIVATE Porque São Utilizadas por Outras Rotinas
Private pcHeader, ;
		pcSubHead, ;
		pcColumn, ;
		paColumns, ;
		pnColsPerPage, ;
		pnTotalHPages, ;
		pcVertKey, ;
		plDoneVert, ;
		pnHPage, ;
		pcEmpresa

#define cnMAX_COL_WIDTH 	6
#define ccTOTALS        	'TOTAL'

* Caso Não Especifique a Saída Desejada Para o Relatório, Assume a Saida Padrão
* (Default = PREVIW), e Caso Especifique Algo Inválido, direciona Para um Arquivo
Do Case
	Case Type('tcOutput') # 'C' .or. IsEmpty(tcOutput) .or. Upper(tcOutput) = 'PREVIEW'
		lcOutput = 'PREVIEW'
	Case Upper(tcOutput) = 'PRINT'
		lcOutput = 'TO PRINT PROMPT'
	Otherwise
		lcOutput = 'TO FILE ' + tcOutput + iif('Visual'$version(),' ASCII', '') + ' NOCONSOLE'
EndCase

pcHeader  = Iif(Type('tcHeader')  = 'C', tcHeader,  '')
pcSubHead = Iif(Type('tcSubHead') = 'C', tcSubHead,  '')
pcColumn  = Iif(Type('tcColumn')  = 'C', tcColumn,  '')
lnMargin  = Iif(Type('tnMargin')  = 'N', tnMargin,  0)
pcEmpresa = Iif(Type('tcEmpresa') = 'C', tcEmpresa, '')

lcField1 = Field(1)
lcField2 = Field(2)
lcField3 = Field(3)
lcAlias  = Alias()

Select &lcField2 ;
  From (lcAlias) ;
 Where !IsEmpty(&lcField2) ;
  Into Array paColumns ;
 Group By 1

lnTotColumns = _tally + 1
Dimension paColumns[lnTotColumns]
paColumns[lnTotColumns] = ccTOTALS

* Cria um Cursor Para o Cross-Table Porque Precisa Adicionar os Registros
* (Ignora os Registros com o Primeiro Campo em Branco Pois Precisa que
* Exista um Correspondente Para Executar o Cross-Table)
lnCurrSelect = Select()

Select 0
lcCursor = CreateUniqueAlias()
lcXTab   = CreateUniqueAlias()
Select &lcField1 As DATAS, &lcField2, &lcField3, '1' as SORT ;
	From (lcAlias) ;
	Where !IsEmpty(&lcField1) ;
	Into Cursor (lcCursor)
Use (DBF(lcCursor)) Again Alias (lcXTab) In 0
Use In (lcCursor)

* Criando os Totais Por Linha do Arquivo
lcTotals = CreateUniqueAlias()
Select &lcField1, ccTOTALS as &lcField2, sum(&lcField3) as &lcField3, '1' as SORT ;
	From (lcAlias) ;
	Where !IsEmpty(&lcField1) ;
	Into Cursor (lcTotals) ;
	Group By 1, 2
Select (lcXTab)
Append From (DBF(lcTotals))

* Adiciona uma Linha em Branco Antes da Linha de Totais
Insert Into (lcXTab) (SORT) values ('8')

* Criando os Totais Por Coluna do Arquivo
Select ccTOTALS as &lcField1, &lcField2, Sum(&lcField3) as &lcField3, '9' as SORT ;
	From (lcXTab) ;
	Into Cursor (lcTotals) ;
	Group By 1, 2
Select (lcXTab)
Append From (DBF(lcTotals))
Use In (lcTotals)

* Indexando a Tabela Pelas Primeiras Duas Colunas
lcIndex = sys(3) + '.IDX'
lcKey   = 'SORT +' + lcField1 + '+' + lcField2
Index on &lcKey to (lcIndex) Compact

* Criando o FRX Para Ser Usado Pelo Report. Definindo o Número de Colunas Por Página
* e o Número Total de Páginas Horizontalmente Utilizadas.
lcReport = Sys(3)

Store 4.5 to lnWidth1  && Largura da Primeira Coluna
Store 5.1 to lnWidth2  && Largura da Segunda Coluna em Diante

pnColsPerPage = CreateReport(lcReport, ;
							 lnWidth1, ;
							 min(lnWidth2, cnMAX_COL_WIDTH), ;
							 lcOutput = 'TO FILE', ;
							 iif(lnWidth2 > cnMAX_COL_WIDTH, 4, 3), ;
							 lnMargin, ;
							 tlDataInt)
pnTotalHPages = Ceiling(lnTotColumns/pnColsPerPage)

pcVertKey  = ''
plDoneVert = .F.
pnHPage    = 1

Compile Report (lcReport)
Report Form (lcReport) &lcOutput

Use
Select (lnCurrSelect)
Erase (lcIndex)
Erase (lcReport + '.FRX')
Erase (lcReport + '.FRT')
*==============================================================================


*==============================================================================
* Função:			CreateReport
* Utilização:		Cria um Relatório (FRX) Com Paginação Horizontal.
* Parâmetros:		tcReport     - Nome do Arquivo a Ser Criado.
*					tnWidth1     - Largura da Primeira Coluna
*					tnWidth2     - Largura da Segunda e das Subsequentes Colunas.
*					tlText       - .T. Para Saída em um Arquivo Texto
*					tnHeadHeight - Altura dos Cabeçalhos de Colunas
*					tnMargin     - Margem Esquerda a Ser Utilizada
*					tlDataInt    - Imprime Data Inteira
* Retorno:			O Número de Colunas Por Página.
*==============================================================================

Function CreateReport
Paramet tcReport, ;
		tnWidth1, ;
		tnWidth2, ;
		tlText, ;
		tnHeadHeight, ;
		tnMargin, ;
		tlDataInt

Private lnCurrSelect, ;
		lcReport, ;
		lnRepWidth, ;
		lnHeader, ;
		lnDetail, ;
		lnHeaderBand, ;
		lnDetailBand, ;
		lnHPos, ;
		lnColumn, ;
		lcPicture, ;
		lnWidth

Private pnVPosFactor, ;
		pnHFieldFactor, ;
		pnHTextFactor, ;
		pnHPosFactor, ;
		pnWFieldFactor, ;
		pnWTextFactor

* Criando o Report
lnCurrSelect = Select()
Create Report (tcReport) From (alias())
Select 0
lcReport = CreateUniqueAlias()
use (tcReport + '.FRX') alias (lcReport) exclusive
zap

#define ccFONT        'Arial'
#define cnSIZE        8
#define cnFACTOR      10000.0000/(12 * 18)	&& 46.2963

pnVPosFactor   = 740.7407
pnHFieldFactor = 740.7407
pnHTextFactor  = 740.7407
pnHPosFactor   = 1388.8889
pnWFieldFactor = 1388.8889
pnWTextFactor  = 1388.8889
Select (lcReport)

lnRepWidth   = 75 && 120
lnHeader     = 8 && 5
lnDetail     = lnHeader + tnHeadHeight + 4
lnHeaderBand = 3
lnDetailBand = 6

* Insere o Cabeçalho do Relatório
do InsereCabecalho

do InsertLine  with lcReport, lnDetailBand, 0, lnDetail + 1.8, tnMargin
Replace SUPEXPR with "SORT = '9'", NOREPEAT with .T.

* Put the first table column in the first column of the report.
do InsertField with lcReport, lnHeaderBand, 'pcColumn', tnWidth1, ;
					tnHeadHeight-0.5, lnHeader+4, tnMargin, 'Left', .t., '', '', 3, 8

lcData = Iif(tlDataInt, 'Subs(evaluate(field(1)),7,2) + "/" + Subs(evaluate(field(1)),5,2) + "/" + Subs(evaluate(field(1)),1,4)', ;
					    'Subs(evaluate(field(1)),5,2) + "/" + Subs(evaluate(field(1)),1,4)')

Do InsertField ;
   With lcReport, ;
   		lnDetailBand, ;
   		'Iif(plDoneVert,"",Iif(Evaluate(field(1))="TOTAL" Or Empty(Evaluate(field(1))), Evaluate(field(1)),' + lcData + '))', ;
   		tnWidth1, tnHeadHeight, lnDetail+2.4, tnMargin

lnHPos = tnMargin + tnWidth1 + 1

* Put in the columns for the report.
lnColumn  = 1
lcPicture = '"99999999.99"'
Do While lnHPos + tnWidth2 < lnRepWidth
	do InsertField with lcReport, lnHeaderBand, ;
		'Iif(Not Empty(Subs(GetColumn(' + Ltrim(Str(lnColumn)) + '),1,10)) And Seek(Subs(GetColumn(' + Ltrim(Str(lnColumn)) + '),1,10), "crSigCdCli", "IClis"), crSigCdCli.RClis, GetColumn(' + Ltrim(Str(lnColumn)) + '))', ;
		tnWidth2+1, tnHeadHeight-0.5, lnHeader+4, lnHPos, 'Right', .F., '', '', 3, 8

	do InsertField with lcReport, lnDetailBand, 'GetCell(' + ltrim(str(lnColumn)) + ')', ;
		tnWidth2 + 1, tnHeadHeight, lnDetail+2.5, lnHPos, 'Right', ;
		.F., '', lcPicture
	lnHPos   = lnHPos + tnWidth2 + 1
	lnColumn = lnColumn + 1
Enddo While lnHPos + tnWidth2 < lnRepWidth

* Put in a record at the end of each row.
do InsertField with lcReport, lnDetailBand, 'NewRow()', tnWidth2, 1, lnDetail, ;
	lnHPos, 'Right', .f., ''

* Update the report width in some of the existing records.
lnWidth = lnHPos - 1 - tnMargin
Replace WIDTH with lnWidth * pnWFieldFactor for WIDTH = 0 and ;
	OBJTYPE <> 9 and OBJTYPE <> 21 and OBJTYPE <> 18 and OBJTYPE <> 1
lnWidth = lnHPos - 1
Locate for EXPR = '"Página: "'
Replace HPOS with (lnWidth - 7.6667) * pnHPosFactor
Locate for EXPR = 'Padl(Alltrim(Str(_pageno,4,0)),4,"0")'
Replace HPOS with (lnWidth - 3) * pnHPosFactor

* Put in the trailer records.

do InsertTrailer with lcReport
If 'Visual' $ version()
	do InsertDE with lcReport
Endif 'Visual' $ version()
Use
Select (lnCurrSelect)
Return lnColumn - 1
*==============================================================================


*==============================================================================
function InsertHeader
*==============================================================================
parameters tcReport
insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		OBJCODE, ;
		EXPR, ;
		VPOS, ;
		WIDTH, ;
		FONTFACE, ;
		FONTSIZE, ;
		RULER, ;
		GRID, ;
		GRIDV, ;
		GRIDH, ;
		ADDALIAS, ;
		CURPOS) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		1, ;
		53, ;
		'ORIENTATION=1'+chr(13)+chr(10)+'PAPERSIZE=1', ;
		1, ;
		-1, ;
		ccFONT, ;
		cnSIZE, ;
		1, ;
		.T., ;
		12, ;
		12, ;
		.T., ;
		.T.)
Return
*==============================================================================

*==============================================================================
function InsertTrailer
*==============================================================================
parameters tcReport
insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		VPOS, ;
		HPOS, ;
		HEIGHT, ;
		WIDTH, ;
		PENRED, ;
		FONTFACE, ;
		FONTSIZE) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		23, ;
		16, ;
		8, ;
		12, ;
		8, ;
		4, ;
		ccFONT, ;
		cnSIZE)
return
*****************
function InsertDE
*****************

parameters tcReport
insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		NAME, ;
		EXPR, ;
		TAG ) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		25, ;
		'dataenvironment', ;
		'Name = "Dataenvironment"', ;
		'PROCEDURE Init'+Chr(13)+Chr(10)+;
		'If WExist("Report Designer")'+Chr(13)+Chr(10)+;
		'   Zoom Window "Report Designer" Max'+Chr(13)+Chr(10)+;
		'EndIf'+Chr(13)+Chr(10)+;
		'EndProc')
return
*==============================================================================
function InsertField
*==============================================================================
paramet tcReport, ;
		tnBand, ;
		tcExpression, ;
		tnWidth, ;
		tnHeight, ;
		tnVPos, ;
		tnHPos, ;
		tcAlign, ;
		tlStretch, ;
		tcStyle, ;
		tcPicture, ;
		tcEstilodaFonte, ;
		tcTamanhodaFonte
private lnAlign, ;
		lcPicture, ;
		lcStyle, ;
		lnWidth, ;
		lnVPos, ;
		lnHPos
do case
	case type('tcAlign') <> 'C' or IsEmpty(tcAlign) or tcAlign = 'Left'
		lnAlign = 0
	case tcAlign = 'Right'
		lnAlign = 1
	otherwise
		lnAlign = 2
endcase
insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		OBJCODE, ;
		EXPR, ;
		HEIGHT, ;
		WIDTH, ;
		VPOS, ;
		HPOS, ;
		PICTURE, ;
		STYLE, ;
		PENRED, ;
		PENGREEN, ;
		PENBLUE, ;
		FILLRED, ;
		FILLGREEN, ;
		FILLBLUE, ;
		MODE, ;
		TOP, ;
		RESETTOTAL, ;
		SUPRPCOL, ;
		FLOAT, ;
		STRETCH, ;
		OFFSET, ;
		SUPALWAYS, ;
		FONTFACE, ;
		FONTSIZE, ; 
		FONTSTYLE, ;
		SPACING) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		8, ;
		0, ;
		tcExpression, ;
		tnHeight * pnHFieldFactor, ;
		tnWidth  * pnWFieldFactor, ;
		(tnVPos  * pnVPosFactor) + ((tnBand - 1) * cnFACTOR), ;
		tnHPos   * pnHPosFactor, ;
		iif(IsEmpty(tcPicture), '', tcPicture), ;
		iif(IsEmpty(tcStyle),   '', tcStyle), ;
		-1, ;
		-1, ;
		-1, ;
		-1, ;
		-1, ;
		-1, ;
		1, ;
		.f., ;
		1, ;
		3, ;
		.T., ;
		tlStretch, ;
		lnAlign, ;
		.T., ;
		ccFont, ;
		Iif(IsEmpty(tcTamanhodaFonte),cnSize,tcTamanhodaFonte), ;
		Iif(IsEmpty(tcEstilodaFonte), 0, tcEstilodaFonte), ;
		0)
return
*==============================================================================

*==============================================================================
function InsertText
*==============================================================================
paramet tcReport, ;
		tnBand, ;
		tcExpression, ;
		tnWidth, ;
		tnHeight, ;
		tnVPos, ;
		tnHPos, ;
		tcAlign, ;
		tcStyle, ;
		tcEstilodaFonte, ;
		tcTamanhodaFonte

private lnAlign, ;
		lcStyle, ;
		lnWidth, ;
		lnVPos, ;
		lnHPos
do case
	case type('tcAlign') <> 'C' or IsEmpty(tcAlign) or tcAlign = 'Left'
		lnAlign = 0
	case tcAlign = 'Right'
		lnAlign = 1
	otherwise
		lnAlign = 2
endcase
lcStyle = iif(IsEmpty(tcStyle), '', tcStyle)
lnWidth = tnWidth * pnWTextFactor
lnVPos  = tnVPos  * pnVPosFactor + tnBand * cnFACTOR
lnHPos  = tnHPos  * pnHPosFactor
insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		OBJCODE, ;
		EXPR, ;
		HEIGHT, ;
		WIDTH, ;
		VPOS, ;
		HPOS, ;
		STYLE, ;
		PENRED, ;
		PENGREEN, ;
		PENBLUE, ;
		FILLRED, ;
		FILLGREEN, ;
		FILLBLUE, ;
		MODE, ;
		TOP, ;
		RESETTOTAL, ;
		SUPRPCOL, ;
		STRETCH, ;
		OFFSET, ;
		SUPALWAYS, ;
		FONTFACE, ;
		FONTSIZE, ;
		FONTSTYLE) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		5, ;
		0, ;
		tcExpression, ;
		tnHeight * pnHTextFactor, ;
		lnWidth, ;
		lnVPos, ;
		lnHPos, ;
		lcStyle, ;
		-1, ;
		-1, ;
		-1, ;
		-1, ;
		-1, ;
		-1, ;
		1, ;
		.T., ;
		1, ;
		3, ;
		.T., ;
		lnAlign, ;
		.T., ;
		ccFONT, ;
		Iif(IsEmpty(tcTamanhodaFonte),cnSize,tcTamanhodaFonte), ;
		Iif(IsEmpty(tcEstilodaFonte), 0, tcEstilodaFonte))
return
*==============================================================================

*==============================================================================
function InsertBand
*==============================================================================
Paramet tcReport, ;
		tnBand, ;
		tcBand, ;
		tnHeight
Private lnCode

Do Case
	Case tcBand = 'Page Header'
		lnCode = 1
	Case tcBand = 'Detail'
		lnCode = 4
	Case tcBand = 'Page Footer'
		lnCode = 7
	Case tcBand = 'Summary'
		lnCode = 8
Endcase
Insert Into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		OBJCODE, ;
		HEIGHT) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		9, ;
		lnCode, ;
		(tnHeight * pnVPosFactor) + ((tnBand - 1) * cnFACTOR))
Return
*==============================================================================


*==============================================================================
function InsertLine
*==============================================================================
parameters  tcReport, ;
			tnBand, ;
			tnWidth, ;
			tnVPos, ;
			tnHPos
insert into (tcReport) ;
			(PLATFORM, ;
			UNIQUEID, ;
			OBJTYPE, ;
			OBJCODE, ;
			HEIGHT, ;
			WIDTH, ;
			VPOS, ;
			HPOS, ;
			FLOAT, ;
			PENSIZE, ;
			PENPAT, ;
			SUPALWAYS) ;
	values ;
			('WINDOWS', ;
			sys(2015), ;
			6, ;
			0, ;
			cnFACTOR, ;
			tnWidth * pnWFieldFactor, ;
			tnVPos * pnVPosFactor + (tnBand - 1) * cnFACTOR + 8 * cnFACTOR, ;
			tnHPos * pnHPosFactor, ;
			.T., ;
			1, ;
			8, ;
			.T.)
return
*==============================================================================

*==============================================================================
* Function:			CreateUniqueAlias
* Purpose:			Creates a unique alias
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		none
* Returns:			a unique alias
* Environment in:	none
* Environment out:	none
*==============================================================================
function CreateUniqueAlias
private lcAlias
lcAlias = sys(2015)
do while used(lcAlias)
	lcAlias = sys(2015)
enddo while used(lcAlias)
return lcAlias

*===========================================================================
* Function:			NumericPicture
* Purpose:			Calculate the picture for a numeric field with commas
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	10/14/96
* Parameters:		tnWidth - the width of the field
* Returns:			a numeric picture string with commas
* Environment in:	none
* Environment out:	none
* Routines used:	none
*===========================================================================

function NumericPicture
parameters tnWidth
private lcPicture
lcPicture = '9'
do while len(lcPicture) < tnWidth
	if mod(len(lcPicture) + 1, 4) = 0
		lcPicture = '9,' + lcPicture
	else
		lcPicture = '9' + lcPicture
	endif mod(len(lcPicture) ...
enddo while len(lcPicture) < tnWidth
return lcPicture

*==============================================================================
* Function:			GetColumn
* Purpose:			UDF called from the column headings in the FRX: gets the
*						heading for the specified column from the paColumns
*						array
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		tnColumn - the column number
* Returns:			the column heading for the specified column or a blank
*						value if there is no such column
* Environment in:	pnHPage and pnColsPerPage have been defined
*					the paColumns array contains the column headings
* Environment out:	none
*==============================================================================

function GetColumn
parameters tnColumn
private lnColumn
lnColumn = pnHPage * pnColsPerPage + tnColumn
return iif(lnColumn > alen(paColumns), '', paColumns[lnColumn])

*==============================================================================
* Function:			GetCell
* Purpose:			UDF called from each cell in the FRX: gets the value for
*						the specified column from the current row
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		tnColumn - the column number
* Returns:			the column heading for the specified column or a blank
*						value if there is no such column
* Environment in:	pnHPage, pnColsPerPage, and plDoneVert have been defined
*					the paColumns array contains the column headings
*					the cross-tab cursor is selected and indexed
* Environment out:	the cross-tab cursor may have been positioned to a new
*						record
*==============================================================================

function GetCell
parameters tnColumn
private lnColumn, ;
	luReturn, ;
	lnRecno, ;
	lcXTab1, ;
	lcXTab2
lnColumn = pnHPage * pnColsPerPage + tnColumn

* If there is no such column or we're done the vertical pages, return a blank
* value.

if lnColumn > alen(paColumns) or plDoneVert
	luReturn = ''

* Save the current record pointer and get the values for the current row and
* column.

else
	lnRecno = recno()
	lcXTab1 = evaluate(field(1))
	lcXTab2 = paColumns[lnColumn]
	do case

* Sort "8" means the blank row just before the totals row, so return a blank
* value.

		case SORT = '8'
			luReturn = ''

* Find the appropriate record in the cursor (either a totals or a regular
* record) and get the value of its "cell" field.

		case seek(iif(trim(lcXTab1) == ccTOTALS, '9', '1') + lcXTab1 + lcXTab2)
			luReturn = evaluate(field(3))

* We couldn't find an appropriate record, so use a 0 and return to the former
* record.

		otherwise
			luReturn = 0
			go lnRecno
	endcase
endif lnColumn > alen(paColumns) ...
return luReturn

*==============================================================================
* Function:			NewPage
* Purpose:			UDF called from the FRX: handle a new page
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		none
* Returns:			a blank value
* Environment in:	pnHPage, pnTotalHPages, and pcVertKey have been defined
*					the cross-tab cursor is selected and indexed
* Environment out:	pnHPage is set to the next horizontal page
*					plDoneVert is set to .F.
*					if this is the first horizontal page, pcVertKey is set to
*						the key value for the current record
*					if this isn't the first horizontal page, the cross-tab
*						cursor is positioned to the same record as the first
*						row for the first horizontal page for this vertical
*						page
*==============================================================================

function NewPage
pnHPage    = ((_pageno - 1) % pnTotalHPages)
plDoneVert = .F.
if pnHPage = 0
	pcVertKey = evaluate(key(val(sys(21))))
else
	seek pcVertKey
endif pnHPage = 0
return ''

*==============================================================================
* Function:			NewRow
* Purpose:			UDF called from the FRX: handle the end of a row
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		none
* Returns:			a blank value
* Environment in:	pnHPage, pnTotalHPages, plDoneVert, and pcVertKey have been
*						defined
*					the cross-tab cursor is selected and indexed
* Environment out:	the cross-tab cursor is positioned to the record before the
*						next row for the current horizontal and vertical page
*						(it's the record before because the FRX does its own
*						SKIP)
*					if there are no more records but we're not done all the
*						horizontal pages, plDoneVert is set to .T. (we're done
*						the vertical pages) and the cross-tab cursor is
*						positioned to the same record as the first row for the
*						first horizontal page for this vertical page
*==============================================================================

function NewRow
private lcField, ;
	lcValue
lcField = field(1)
lcValue = evaluate(lcField)
scan while &lcField = lcValue
endscan while &lcField = lcValue
if eof() and pnHPage + 1 < pnTotalHPages
	plDoneVert = .T.
	seek pcVertKey
else
	skip -1
endif eof() ...
return ''

*===========================================================================
Function InsereCabecalho

* Inserir o Cabeçalho e as Marcas das "Bands" (Faixas Separadoras das Seções do Report)
do InsertHeader with lcReport
do InsertBand   with lcReport, 1, 'Page Header', lnDetail      && Faixa Abaixo do Cabeçalho
do InsertBand   with lcReport, 2, 'Detail',      lnDetail - 13 && Faixa Abaixo dos Dados
do InsertBand   with lcReport, 3, 'Page Footer', lnDetail - 8  && Faixa Abaixo do Rodapé

* Inicializa Uma Nova Página no Relatório
do InsertField with lcReport, lnHeaderBand, 'NewPage()', 1, 1, 0, tnMargin

* Inserir Linha Acima da Data/Hora/Empresa/Página (#1)
do InsertLine with lcReport, lnHeaderBand, 0, 1, tnMargin

* Inserir a Data do Cabeçalho
do InsertField with lcReport, lnHeaderBand, 'date()', Iif(Set('CENTURY')='ON', 8, 6), ;
					tnHeadHeight, 2, tnMargin, '', .T., '', '', 3, 10

* Inserir a Hora do Cabeçalho
do InsertField with lcReport, lnHeaderBand, 'Time()', 8, ;
					tnHeadHeight, 2, tnMargin + 6, '', .T., '', '', 3, 10

* Inserir o Nome da Empresa
do InsertField with lcReport, lnHeaderBand, 'Alltrim(pcEmpresa)', 46, ;
					tnHeadHeight, 2, tnMargin+14, 'Center', .T., 'C', '"@I"', 3, 10

* Inserir o Número da Página no Canto Superior Direito
do InsertText  with lcReport, lnHeaderBand, '"Página: "', 4, ;
					tnHeadHeight, 2, tnMargin + (lnRepWidth - 15), 'Left', '', 3, 10
do InsertField with lcReport, lnHeaderBand, 'Padl(Alltrim(Str(_pageno,4,0)),4,"0")', 3, ;
					tnHeadHeight, 2, tnMargin + (lnRepWidth - 11), 'Left', .T., '', '', 3, 10

* Inserir Linha ABaixo da Data/Empresa/Página (#2)
do InsertLine with lcReport, lnHeaderBand, 0, 4.6, tnMargin

* Insere o Título do Relatório
do InsertField with lcReport, lnHeaderBand, "iif(type('pcHeader') = 'C', trim(pcHeader), '')", 0, ;
					tnHeadHeight, 5.5, tnMargin, 'Center', .T., 'C', '"@I"', 3, 14
do InsertField with lcReport, lnHeaderBand, "iif(type('pcSubHead') = 'C', trim(pcSubHead), '')", 0, ;
					tnHeadHeight-0.5, 8.6, tnMargin, 'Center', .T., 'C', '"@I"', 3, 10

* Inserir Linha Acima dos Cabeçalhos das Colunas (#3)
do InsertLine  with lcReport, lnHeaderBand, 0, 11, tnMargin

* Inserir Linha Abaixo dos Cabeçalhos das Colunas (#4)
do InsertLine  with lcReport, lnHeaderBand, 0, 14, tnMargin

* Inserir Linha No Rodapé (#4)
do InsertLine  with lcReport, lnHeaderBand, 0, 23, tnMargin
Replace SUPEXPR with "SORT # '9'", NOREPEAT with .T.

Return
*===========================================================================

