*==============================================================================
* Procedure:		SigRePmv
* Purpose:			Print a horizontally paginated cross-tab report
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		tcColumn - the heading to print for the first column
*					tcHeader - the header to print on each page
*					tcOutput - the output device (if it isn't passed, 'PREVIEW'
*						is used
*					tnMargin - the left margin for the report (if it isn't
*						passed, 0 is used)
* Environment in:	the selected table has 3 columns (the names of which are
*						unimportant) -- the first column contains the "row"
*						values, the second column contains the "column" values,
*						and the third column contains the count. The table can
*						have additional columns, but they're ignored.
* Environment out:	the report has been printed
*==============================================================================

parameters tcColumn, ;
	tcHeader, ;
	tcOutput, ;
	tnMargin, ;
	tcEmp, 	  ;
	tnOrdem 
private lcOutput, ;
	lnMargin, ;
	lcField1, ;
	lcField2, ;
	lcField3, ;
	lcAlias, ;
	lnTotColumns, ;
	lnCurrSelect, ;
	lcTotals, ;
	lcXTab, ;
	lcIndex, ;
	lcKey, ;
	lcReport, ;
	lnWidth1, ;
	lnWidth2, ;
	lnCurrAscii, ;
	pcStrgMes

* These variables need to be defined as PRIVATE even in VFP because some
* subroutines use these values.

private pcHeader, ;
	pcColumn, ;
	paColumns, ;
	pnColsPerPage, ;
	pnTotalHPages, ;
	pcVertKey, ;
	plDoneVert, ;
	pnHPage

* Define some constants.

#define cnMAX_COL_WIDTH         30
#define ccTOTALS                'Total'

* If the output device isn't specified, use "PREVIEW". Otherwise, use the
* appropriate output clause for REPORT FORM.

do case
	case type('tcOutput') <> 'C' or IsEmpty(tcOutput) or ;
		upper(tcOutput) = 'PREVIEW'
		lcOutput = 'PREVIEW'
	case upper(tcOutput) = 'PRINT'
		lcOutput = 'TO PRINT PROMPT'
	otherwise
		lcOutput = 'TO FILE ' + tcOutput + ;
			iif('Visual' $ version(), ' ASCII', '') + ' NOCONSOLE'
endcase

* If the report header and first column heading aren't specified, use blank
* values instead. Use 0 for the left margin if it isn't specified.

pcStrgMes    = 'Janeiro  FevereiroMarço    Abril    Maio     Junho    Julho    Agosto   Setembro Outubro  Novembro Dezembro '
pcHeader = iif(type('tcHeader') = 'C', tcHeader, '')
pcColumn = iif(type('tcColumn') = 'C', tcColumn, '')
lnMargin = iif(type('tnMargin') = 'N', tnMargin, 0) + 5
pcEmp = iif(type('tcEmp') = 'C', tcEmp, '')

* Create an array of headings to print in horizontal columns (ignore blank
* entries since they might be there because of records in the first column
* that didn't have any record for the second column in the source tables).
* Determine the total number of columns we'll be printing (it'll be the number
* of unique columns plus one for the "totals" column).

lcField1 = field(1)
lcField2 = field(2)
lcField3 = field(3)
lcField4 = field(5)

lcAlias  = alias()
select &lcField2 ;
	from (lcAlias) ;
	where not IsEmpty(&lcField2) ;
	into array paColumns ;
	group by 1
lnTotColumns = _tally + 1
dimension paColumns[lnTotColumns]
paColumns[lnTotColumns] = ccTOTALS

* Create a cursor from the cross-tab table because we'll be adding records
* (ignore records with a blank first field since they might be there because
* of records in the second column that didn't have any record for the first
* column in the source tables).

lnCurrSelect = select()
select 0
lcCursor = CreateUniqueAlias()
lcXTab   = CreateUniqueAlias()
select &lcField1, ;
		&lcField2, ;
		&lcField3, ;
		&lcField4, ;
		'1' as SORT ;
	from (lcAlias) ;
	where not IsEmpty(&lcField1) ;
	into cursor (lcCursor)
use (dbf(lcCursor)) again alias (lcXTab) in 0
use in (lcCursor)

* Create totals records for the rows.

lcTotals = CreateUniqueAlias()
select &lcField1, ;
		ccTOTALS as &lcField2, ;
		sum(&lcField3) as &lcField3, ;
		&lcField4, ;
		'1' as SORT ;
	from (lcAlias) ;
	where not IsEmpty(&lcField1) ;
	into cursor (lcTotals) ;
	group by 1, 2, 4
select (lcXTab)
append from (dbf(lcTotals))

* Add a blank row that'll appear just above the totals row.

insert into (lcXTab) (SORT) values ('8')

* Create totals records for the columns.

select ccTOTALS as &lcField1, ;
		&lcField2, ;
		sum(&lcField3) as &lcField3, ;
		0 as &lcField4, ;
		'9' as SORT ;
	from (lcXTab) ;
	into cursor (lcTotals) ;
	group by 1, 2
select (lcXTab)
append from (dbf(lcTotals))
use in (lcTotals)

* Index the table on the first two columns.

lcIndex = sys(3) + '.IDX'
lcKey   = 'SORT+' + 'Str(' + lcField4 + ',4)+' + lcField1 + '+' + lcField2 
index on &lcKey to (lcIndex) compact

* Create an FRX to use for the report. Define the number of horizontal columns
* per page and the total number of horizontal pages needed.

lcReport = sys(3)
*!*	lnWidth1 = len(evaluate(lcField1))
Store 20 to lnWidth1
*!*	calculate max(len(trim(&lcField2))) to lnWidth2
Store 10 to lnWidth2
pnColsPerPage = CreateReport(lcReport, lnWidth1, ;
	min(lnWidth2, cnMAX_COL_WIDTH), lcOutput = 'TO FILE', ;
	iif(lnWidth2 > cnMAX_COL_WIDTH, 2, 1), lnMargin)
pnTotalHPages = ceiling(lnTotColumns/pnColsPerPage)

* Define some variables so they exist during the report. pcVertKey contains
* the key for the first record on this horizontal page, plDoneVert is a flag
* to indicate when we're done vertical pages, and pnHPage is the current
* horizontal page.

pcVertKey  = ''
plDoneVert = .F.
pnHPage    = 0

* Run the report.

*!*	#IF 'Visual' $ version()
*!*	lnCurrAscii = _asciicols
*!*	_asciicols  = 160
*!*	#ENDIF
Compile Report (lcReport)
report form (lcReport) &lcOutput

* Clean up and exit.

*!*	#IF 'Visual' $ version()
*!*	_asciicols = lnCurrAscii
*!*	#ENDIF
use
select (lnCurrSelect)
erase (lcIndex)
erase (lcReport + '.FRX')
erase (lcReport + '.FRT')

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
	lcXTab4 = evaluate(field(4))
	lcXTab2 = paColumns[lnColumn]
	do case

* Sort "8" means the blank row just before the totals row, so return a blank
* value.

		case SORT = '8'
			luReturn = ''

* Find the appropriate record in the cursor (either a totals or a regular
* record) and get the value of its "cell" field.

		case seek(iif(trim(lcXTab1) == ccTOTALS, '9', '1')+ str(lcXtab4,4) + lcXTab1 + lcXTab2)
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

*==============================================================================
* Function:			CreateReport
* Purpose:			Create a report (FRX) file for horizontally paginated
*						reports
* Author:			Doug Hennig
* Copyright:		(c) 1996 Stonefield Systems Group Inc.
* Last Revision:	01/01/97
* Parameters:		tcReport     - the name of the report file to create
*					tnWidth1     - the width for the first column
*					tnWidth2     - the width for the second and subsequent
*						columns
*					tlText       - .T. to output in the width for a text file
*					tnHeadHeight - the height for column headings
*					tnMargin     - the left margin to use
* Returns:			the number of columns per page
* Environment in:	a table (which one is unimportant) is open in the current
*						workarea
* Environment out:	the specified report has been created
*==============================================================================

function CreateReport
parameters tcReport, ;
	tnWidth1, ;
	tnWidth2, ;
	tlText, ;
	tnHeadHeight, ;
	tnMargin
private lnCurrSelect, ;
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

* These variables need to be defined as PRIVATE even in VFP because some
* subroutines use these values.

private pnVPosFactor, ;
	pnHFieldFactor, ;
	pnHTextFactor, ;
	pnHPosFactor, ;
	pnWFieldFactor, ;
	pnWTextFactor

* Create the report file.

lnCurrSelect = select()
create report (tcReport) from (alias())
select 0
lcReport = CreateUniqueAlias()
use (tcReport + '.FRX') alias (lcReport) exclusive
zap

* Define the report font and size and horizontal calculation factor. cnFACTOR
* is the number of report units per pixel. It's calculated as report units (a
* value used for all measurements inside the FRX) per inch (10,000) divided by
* points per inch (12) divided by pixels per point (8).

*!*	#define ccFONT        'Courier New'
*!*	#define cnSIZE        10
*!*	#define cnFACTOR      10000.0000/(12 * 8)	&& 104.1666

#define ccFONT        'Arial'
#define cnSIZE        8
#define cnFACTORV      10000.0000/(16 * FontMetric(1, ccFONT, cnSIZE))	&& 104.1666
#define cnFACTORH      10000.0000/(16 * FontMetric(7, ccFONT, cnSIZE))	&& 104.1666

* Calculate some factors for positioning and size. Although some of the
* factors give the same results, they are stored in different variables in
* case things change in the future.

pnVPosFactor   = (fontmetric(1, ccFONT, cnSIZE) + ;
	fontmetric(5, ccFONT, cnSIZE) + 2) * cnFACTORV
pnHFieldFactor = (fontmetric(1, ccFONT, cnSIZE) + ;
	fontmetric(5, ccFONT, cnSIZE) + 2) * cnFACTORH
pnHTextFactor  = (fontmetric(1, ccFONT, cnSIZE) + ;
	fontmetric(5, ccFONT, cnSIZE)) * cnFACTORH
pnHPosFactor   = fontmetric(7, ccFONT, cnSIZE) * cnFACTORH
pnWFieldFactor = fontmetric(7, ccFONT, cnSIZE) * cnFACTORH
pnWTextFactor  = fontmetric(6, ccFONT, cnSIZE) * cnFACTORH

Select (lcReport)

* The width of the report in characters is the width of the report in 0.1 mm
* (as returned by either PRTINFO(4) or PRTINFO(4), depending on whether we're
* using portrait or landscape, which is returned in PRTINFO(1)) divided by 254
* (0.1 mm per inch) to give inches, less 2 x 0.25" margins (left and right
* margins for a typical laser printer), and multiplied by the number of
* characters per inch (10000/pnHPosFactor).

*!*	lnRepWidth = (iif(prtinfo(1) = 1, prtinfo(3), prtinfo(4))/254 - 2 * .25) * ;
*!*		10000/pnHPosFactor

lnRepWidth = 170

* Find out where the each band starts. Column headers will go on line 5 and the
* detail band will be 3 rows plus the header height lower than that.

lnHeader     = 11
lnDetail     = lnHeader + tnHeadHeight + 3
lnHeaderBand = 2
lnDetailBand = 2

* Put in the report header and band records.

do InsertHeader with lcReport
do InsertBand   with lcReport, 1, 'Page Header', lnDetail - 1
do InsertBand   with lcReport, 2, 'Detail',      1
do InsertBand   with lcReport, 3, 'Page Footer', 2

* Put in a record for the NewPage() object.

do InsertField with lcReport, lnHeaderBand, 'NewPage()', 1, 1, 0, tnMargin
replace float with .t.,top with .f.,bottom with .f.
* Insert records for the header band text and fields.

do InsertLine  with lcReport, lnHeaderBand, 0, 1, tnMargin
replace float with .t.,top with .f.,bottom with .f.

do InsertField with lcReport, lnHeaderBand, ;
	"iif(type('pcEmp') = 'C', trim(pcEmp), '')", 0, 6, 2, tnMargin, ;
	'Center', .T., 'C', '"@I"'
replace float with .t.,top with .f.,bottom with .f.

do InsertField with lcReport, lnHeaderBand, 'date()', ;
	iif(set('CENTURY') = 'ON', 10, 8), 6, 2, tnMargin
replace float with .t.,top with .f.,bottom with .f.

do InsertField with lcReport, lnHeaderBand, '"Pagina "+Alltrim(Str(_pageno,20,0))',15 , 6, 2, tnMargin + 135, 'Right', ;
	.F., .F., 'J'
replace float with .t.,top with .f.,bottom with .f.

do InsertLine  with lcReport, lnHeaderBand, 0, 4, tnMargin
replace float with .t.,top with .f.,bottom with .f.

do InsertField with lcReport, lnHeaderBand, ;
	"iif(type('pcHeader') = 'C', trim(pcHeader), '')", 0, 6, 6, tnMargin, ;
	'Center', .T., 'C', '"@I"',10,5
replace float with .t.,top with .f.,bottom with .f.

do InsertLine  with lcReport, lnHeaderBand, 0, lnHeader + tnHeadHeight+1, ;
	tnMargin
replace float with .t.,top with .f.,bottom with .f.

* Add a line just above the details with a Print When so it only appears for
* the "totals" record. Use "lnDetail - 0.5" instead of "lnDetail - 1" for a
* report with less space between rows.

do InsertLine  with lcReport, lnDetailBand, 0, lnDetail - 1, tnMargin
replace SUPEXPR with "SORT = '9'", NOREPEAT with .T.

* Put the first table column in the first column of the report.

do InsertField with lcReport, lnHeaderBand, 'pcColumn', tnWidth1, ;
	6, lnHeader, tnMargin
replace float with .t.,top with .f.,bottom with .f.

do InsertField with lcReport, lnDetailBand, ;
	'iif(plDoneVert, "", evaluate(field(1)))', tnWidth1, 1, lnDetail, tnMargin
replace float with .t.,top with .f.,bottom with .f.
lnHPos = tnMargin + tnWidth1 + 1

* Put in the columns for the report.

lnColumn  = 1
lcPicture = '"' + NumericPicture(tnWidth2) + '"'
do while lnHPos + tnWidth2 < lnRepWidth
	do InsertField with lcReport, lnHeaderBand,Iif(tnOrdem==4,[Iif(Val(Right(AllTrim(GetColumn(]+ltrim(str(lnColumn))+[)),2))=0,GetColumn(]+ltrim(str(lnColumn))+[),SubStr(']+pcStrgMes+[',Val(Right(AllTrim(GetColumn(]+ltrim(str(lnColumn))+[)),2))*9-8,3)+'/'+Left(Alltrim(GetColumn(]+ltrim(str(lnColumn))+[)),4))],'GetColumn('+ltrim(str(lnColumn))+')'),;
	   tnWidth2, tnHeadHeight+4, lnHeader, lnHPos, ;
		'Right'
	replace float with .t.,top with .f.,bottom with .f.

	do InsertField with lcReport, lnDetailBand, 'GetCell(' + ;
		ltrim(str(lnColumn)) + ')', tnWidth2, 1, lnDetail, lnHPos, 'Right', ;
		.F., '', lcPicture
	lnHPos   = lnHPos + tnWidth2 + 1
	lnColumn = lnColumn + 1
enddo while lnHPos + tnWidth2 < lnRepWidth

* Put in a record at the end of each row.

do InsertField with lcReport, lnDetailBand, 'NewRow()', 1, 1, lnDetail, ;
	lnHPos, 'Right'

* Update the report width in some of the existing records.

lnWidth = lnHPos - 1 - tnMargin
replace WIDTH with lnWidth * pnWFieldFactor for WIDTH = 0 and ;
	OBJTYPE <> 9 and OBJTYPE <> 21 and OBJTYPE <> 18 and OBJTYPE <> 1
lnWidth = lnHPos - 1
locate for EXPR = '"Pagina"'
replace HPOS with (lnWidth - 7.6667) * pnHPosFactor
locate for EXPR = '_pageno'
replace HPOS with (lnWidth - 3) * pnHPosFactor

* Put in the trailer records.

do InsertTrailer with lcReport
if 'Visual' $ version()
	do InsertDE with lcReport
endif 'Visual' $ version()
use
select (lnCurrSelect)
return lnColumn - 1

*********************
function InsertHeader
*********************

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
return

**********************
function InsertTrailer
**********************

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

********************
function InsertField
********************

parameters tcReport, ;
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
	tnFontSize, ;
	tnFontStyle, ;
	tnPenRed, ;
	tnPenGreen, ;
	tnPenBlue, ;
	tnFillRed, ;
	tnFillGreen, ;
	tnFillBlue, ;
	tnMode
private lnAlign, ;
	lcPicture, ;
	lcStyle, ;
	lnWidth, ;
	lnVPos, ;
	lnHPos, ;
	lnFontSize, ;
	lnFontStyle, ;
	lnPenRed, ;
	lnPenGreen, ;
	lnPenBlue, ;
	lnFillRed, ;
	lnFillGreen, ;
	lnFillBlue, ;
	lnMode
do case
	case type('tcAlign') <> 'C' or IsEmpty(tcAlign) or tcAlign = 'Left'
		lnAlign = 0
	case tcAlign = 'Right'
		lnAlign = 1
	otherwise
		lnAlign = 2
endcase

lcPicture = iif(IsEmpty(tcPicture), '', tcPicture)
lcStyle   = iif(IsEmpty(tcStyle),   '', tcStyle)
lnWidth   = tnWidth * pnWFieldFactor
lnVPos    = tnVPos  * pnVPosFactor + (tnBand - 1) * cnFACTORV
lnHPos    = tnHPos  * pnHPosFactor
lnFontsize = iif(type('tnFontSize')='N',tnFontSize,8)
lnFontStyle = iif(type('tnFontStyle')='N',tnFontStyle,0)
lnPenRed = iif(type('tnPenRed')='N',tnPenRed,-1)
lnPenGreen = iif(type('tnPenGreen')='N',tnPenGreen,-1)
lnPenBlue = iif(type('tnPenBlue')='N',tnPenBlue,-1)
lnFillRed = iif(type('tnFillRed')='N',tnFillRed,-1)
lnFillGreen = iif(type('tnFillGreen')='N',tnFillGreen,-1)
lnFillBlue  = iif(type('tnFillBlue')='N',tnFillBlue,-1)
lnMode  = iif(type('tnMode')='N',tnMode,1)
insert into (tcReport) ; &&1
		(PLATFORM, ;	&&2
		UNIQUEID, ;	&&3
		OBJTYPE, ;	&&4
		OBJCODE, ;	&&5
		EXPR, ;	&&6
		HEIGHT, ;	&&7
		WIDTH, ;	&&8
		VPOS, ;		&&9
		HPOS, ;		&&10
		PICTURE, ;	&&11
		STYLE, ;	&&12
		PENRED, ;	&&13
		PENGREEN, ;	&&14
		PENBLUE, ;	&&15
		FILLRED, ;	&&16
		FILLGREEN, ;&&17
		FILLBLUE, ;	&&18
		MODE, ;		&&19
		TOP, ;		&&20
		RESETTOTAL, ;	&&21
		SUPRPCOL, ;		&&22
		STRETCH, ;		&&23
		OFFSET, ;		&&24
		SUPALWAYS, ;	&&25
		FONTFACE, ;		&&26
		FONTSIZE,;
		FONTSTYLE, ;
		SUPEXPR) ;	
	values ;
		('WINDOWS', ;
		sys(2015), ;
		8, ;
		0, ;
		tcExpression, ;
		pnHFieldFactor * tnHeight, ;
		lnWidth, ;
		lnVPos, ;
		lnHPos, ;
		lcPicture, ;
		lcStyle, ;
		lnPenRed, ;
		lnPenGreen, ;
		lnPenBlue, ;
		lnFillRed, ;
		lnFillGreen, ;
		lnFillBlue, ;
		lnMode, ;
		.T., ;
		1, ;
		3, ;
		tlStretch, ;
		lnAlign, ;
		.T., ;
		ccFONT, ;
		lnFontSize, ;
		lnFontStyle, ;
		"")
return

********************
function InsertShape
********************

parameters tcReport, ;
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
	tnFontSize, ;
	tnFontStyle, ;
	tnPenRed, ;
	tnPenGreen, ;
	tnPenBlue, ;
	tnFillRed, ;
	tnFillGreen, ;
	tnFillBlue, ;
	tnMode
private lnAlign, ;
	lcPicture, ;
	lcStyle, ;
	lnWidth, ;
	lnVPos, ;
	lnHPos, ;
	lnFontSize, ;
	lnFontStyle, ;
	lnPenRed, ;
	lnPenGreen, ;
	lnPenBlue, ;
	lnFillRed, ;
	lnFillGreen, ;
	lnFillBlue, ;
	lnMode
do case
	case type('tcAlign') <> 'C' or IsEmpty(tcAlign) or tcAlign = 'Left'
		lnAlign = 0
	case tcAlign = 'Right'
		lnAlign = 1
	otherwise
		lnAlign = 2
endcase

lcPicture = iif(IsEmpty(tcPicture), '', tcPicture)
lcStyle   = iif(IsEmpty(tcStyle),   '', tcStyle)
lnWidth   = tnWidth * pnWFieldFactor
lnVPos    = tnVPos  * pnVPosFactor + (tnBand - 1) * cnFACTORV
lnHPos    = tnHPos  * pnHPosFactor
lnFontsize = iif(type('tnFontSize')='N',tnFontSize,6)
lnFontStyle = iif(type('tnFontStyle')='N',tnFontStyle,0)
lnPenRed = iif(type('tnPenRed')='N',tnPenRed,-1)
lnPenGreen = iif(type('tnPenGreen')='N',tnPenGreen,-1)
lnPenBlue = iif(type('tnPenBlue')='N',tnPenBlue,-1)
lnFillRed = iif(type('tnFillRed')='N',tnFillRed,-1)
lnFillGreen = iif(type('tnFillGreen')='N',tnFillGreen,-1)
lnFillBlue  = iif(type('tnFillBlue')='N',tnFillBlue,-1)
lnMode  = iif(type('tnMode')='N',tnMode,1)
insert into (tcReport) ; &&1
		(PLATFORM, ;	&&2
		UNIQUEID, ;	&&3
		OBJTYPE, ;	&&4
		OBJCODE, ;	&&5
		EXPR, ;	&&6
		HEIGHT, ;	&&7
		WIDTH, ;	&&8
		VPOS, ;		&&9
		HPOS, ;		&&10
		PICTURE, ;	&&11
		STYLE, ;	&&12
		PENRED, ;	&&13
		PENGREEN, ;	&&14
		PENBLUE, ;	&&15
		FILLRED, ;	&&16
		FILLGREEN, ;&&17
		FILLBLUE, ;	&&18
		MODE, ;		&&19
		TOP, ;		&&20
		RESETTOTAL, ;	&&21
		SUPRPCOL, ;		&&22
		STRETCH, ;		&&23
		OFFSET, ;		&&24
		SUPALWAYS, ;	&&25
		FONTFACE, ;		&&26
		FONTSIZE,;
		FONTSTYLE, ;
		PENSIZE, ;
		PENPAT, ;
		FILLPAT, ;
		SUPEXPR) ;	
	values ;
		('WINDOWS', ;
		sys(2015), ;
		7, ;
		4, ;
		tcExpression, ;
		pnHFieldFactor * tnHeight, ;
		lnWidth, ;
		lnVPos, ;
		lnHPos, ;
		lcPicture, ;
		lcStyle, ;
		0, ;
		0, ;
		0, ;
		lnFillRed, ;
		lnFillGreen, ;
		lnFillBlue, ;
		lnMode, ;
		.T., ;
		1, ;
		3, ;
		tlStretch, ;
		lnAlign, ;
		.T., ;
		ccFONT, ;
		0, ;
		0, ;
		1, ;
		0, ;
		1, ;
		"")
return

*******************
function InsertText
*******************

parameters tcReport, ;
	tnBand, ;
	tcExpression, ;
	tnWidth, ;
	tnVPos, ;
	tnHPos, ;
	tcAlign, ;
	tcStyle, ;
	tnFontSize 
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
lnVPos  = tnVPos  * pnVPosFactor + tnBand * cnFACTORV
lnHPos  = tnHPos  * pnHPosFactor
lnFontsize = iif(type('tnFontSize')='N',tnFontSize,8)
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
		SUPEXPR) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		5, ;
		0, ;
		tcExpression, ;
		pnHTextFactor, ;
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
		lnFontSIZE, ;
		"")
return

*******************
function InsertBand
*******************

parameters tcReport, ;
	tnBand, ;
	tcBand, ;
	tnHeight
private lnCode
do case
	case tcBand = 'Page Header'
		lnCode = 1
	case tcBand = 'Detail'
		lnCode = 4
	case tcBand = 'Page Footer'
		lnCode = 7
	case tcBand = 'Summary'
		lnCode = 8
endcase
insert into (tcReport) ;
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
		tnHeight * pnVPosFactor + (tnBand - 1) * cnFACTORV)
return

*******************
function InsertLine
*******************
parameters tcReport, ;
	tnBand, ;
	tnWidth, ;
	tnVPos, ;
	tnHPos, ;
	tnHeight, ;
	tnPenSize
private lnHeight
lnHeight = iif(type('tnHeight')='N',tnHeight* pnHFieldFactor,cnFACTORH)
lnPenSize = iif(type('tnPenSize')='N',tnPenSize,0)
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
		SUPALWAYS, ;
		SUPEXPR) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		6, ;
		0, ;
		lnHeight, ;
		tnWidth * pnWFieldFactor, ;
		tnVPos * pnVPosFactor + (tnBand - 1) * cnFACTORV + 8 * cnFACTORV, ;
		tnHPos * pnHPosFactor, ;
		.t., ;
		lnPenSize, ;
		8, ;
		.T., ;
		"")
return


*******************
function InsertGroup
*******************
parameters tcReport, ;
	tcGroup
insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		EXPR, ;
		OBJTYPE, ;
		OBJCODE, ;
		NOREPEAT, ;
		PAGEBREAK, ;
		COLBREAK, ;
		RESETPAGE) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		"PAGINAS", ;
		9, ;
		3, ;
		.T., ;
		.T., ;
		.F., ;
		.F.)
return

**********************
function InsertPicture
**********************

parameters tcReport, ;
	tnBand, ;
	tcExpression, ;
	tnWidth, ;
	tnHeight, ;
	tnVPos, ;
	tnHPos, ;
	tcPicture
private lcPicture, ;
	lnWidth, ;
	lnVPos, ;
	lnHPos, ;
	lnHeight

lcPicture = iif(IsEmpty(tcPicture), '', '"'+tcPicture+'"')
lnHeight = iif(type('tnHeight')='N',tnHeight* pnHFieldFactor,cnFACTORH)
lnWidth   = tnWidth * pnWFieldFactor
lnVPos    = tnVPos  * pnVPosFactor + (tnBand - 1) * cnFACTORV
lnHPos    = tnHPos  * pnHPosFactor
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
		GENERAL, ;
		MODE, ;		
		SUPALWAYS) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		17, ;
		0, ;
		tcExpression, ;
		pnHFieldFactor * tnHeight, ;
		lnWidth, ;
		lnVPos, ;
		lnHPos, ;
		lcPicture, ;
		1, ;
		1, ;
		.T.)
return

**************************
 Function InsertNewPage
**************************

Select (lcReport)

* The width of the report in characters is the width of the report in 0.1 mm
* (as returned by either PRTINFO(4) or PRTINFO(4), depending on whether we're
* using portrait or landscape, which is returned in PRTINFO(1)) divided by 254
* (0.1 mm per inch) to give inches, less 2 x 0.25" margins (left and right
* margins for a typical laser printer), and multiplied by the number of
* characters per inch (10000/pnHPosFactor).

***lnRepWidth = (iif(prtinfo(1) = 1, prtinfo(3), prtinfo(4))/254 - 2 * .25) * ;
		10000/pnHPosFactor

lnRepWidth = 180

* Find out where the each band starts. Column headers will go on line 5 and the
* detail band will be 3 rows plus the header height lower than that.

lnHeader     = 11
lnDetail     = lnHeader + tnHeadHeight + 1
lnHeaderBand = 1
lnDetailBand = 2
lnDetailInic = 500

* Put in the report header and band records.

do InsertHeader with lcReport
do InsertBand   with lcReport, 1, 'Page Header', lnDetail - 1
do InsertBand   with lcReport, 2, 'Detail',  15000

do InsertBand   with lcReport, 3, 'Page Footer', 0

* Put in a record for the NewPage() object.
*****
*do InsertField with lcReport, lnHeaderBand, 'NewPage()', 1, 1, 0, tnMargin

* Insert records for the header band text and fields.
*****

do InsertLine  with lcReport, lnHeaderBand, .165, 4 , tnMargin ,7,3
replace float with .t.,top with .f.,bottom with .f.

do InsertLine  with lcReport, lnHeaderBand, 169,4, tnMargin,'',4
replace float with .t.,top with .f.,bottom with .f.

do InsertLine  with lcReport, lnHeaderBand, .165, 4 , tnMargin+169 ,7,3
replace float with .t.,top with .f.,bottom with .f.

return

**************************
 Function InsertNewHeader
**************************

lcPicture = 'CADASTRO.BMP'
do InsertPicture with lcReport, lnHeaderBand,'',15,10,6,2,lcPicture

lnPenRed = 0
lnPenGreen = 0
lnPenBlue = 160
pcHeader = 'Programa de Produção Texturação '
do InsertField with lcReport, lnHeaderBand, ;
	'"Programa de Produção Texturação "', 50, 2, 5, 60, ;
	'Center', .T., 'C', '"@I"',9,1,lnPenRed,lnPenGreen,lnPenBlue

lnPenRed = 255
lnPenGreen = 0
lnPenBlue = 0
do InsertText  with lcReport, lnHeaderBand, '"Mês : "', 6,5,140,'','',8
do InsertField with lcReport, lnHeaderBand, 'tcmes+"/"+tcano', ;
	20, 2, 5, 146, 'Left',.f.,.f.,'',8,0,lnPenRed,lnPenGreen,lnPenBlue

lnPenRed = 0
lnPenGreen = 0
lnPenBlue = 160
pcHeader = 'Unidade Jacareí'
do InsertField with lcReport, lnHeaderBand, ;
	'"Unidade Jacareí"', 50, 2, 7, 60, ;
	'Center', .T., 'C', '"@I"',9,1,lnPenRed,lnPenGreen,lnPenBlue
	
lnPenRed = 255
lnPenGreen = 0
lnPenBlue = 0
do InsertField with lcReport, lnHeaderBand, '"Versão "+tcversao', ;
	9, 2, 7.2, 140, 'Left',.f.,.f.,'',8,0,lnPenRed,lnPenGreen,lnPenBlue

do InsertText  with lcReport, lnHeaderBand, '"Data de Emissão : "', 18, 9.5,140,'','',7
do InsertField with lcReport, lnHeaderBand, 'date()', ;
	iif(set('CENTURY') = 'ON', 10, 8), 1, 9.5, 150, 'Right',.f.,.f.,'',7 &&tnMargin
*!*	do InsertText  with lcReport, lnHeaderBand, '"Page"', 4, 6, 1,6
*!*	do InsertField with lcReport, lnHeaderBand, '_pageno', 3, 1, 6, 6, 'Right', ;
*!*		.F., .F., 'J',6
do InsertLine  with lcReport, lnHeaderBand, .165, lnHeader-1 , tnMargin ,2.5,3
do InsertLine  with lcReport, lnHeaderBand, 169, lnHeader - 1, tnMargin,.2,3
do InsertLine  with lcReport, lnHeaderBand, 169, lnHeader + tnHeadHeight+2, ;
	tnMargin,.2,3

* Add a line just above the details with a Print When so it only appears for
* the "totals" record. Use "lnDetail - 0.5" instead of "lnDetail - 1" for a
* report with less space between rows.


* Put the first table column in the first column of the report.
tnMargin = 9
ndiames = val(left(dtoc(GoMonth(ctod('1/'+tcmesano),1)-1),2))
for lncolumn  = 1 to ndiames
	pcColumn = padc(transform(lncolumn,'@Z 99'),6)
	tnWidth1 = 6
	tnMargin = tnMargin + 5
	do InsertLine  with lcReport, lnHeaderBand, .165, lnHeader-1 , tnMargin ,2.2
	ndsemana = str(lncolumn,2)+'/'+tcmesano
	If Inlist(dow(ctod(ndsemana)),1,7)
			lnPenRed = 0
			lnPenGreen = 0
			lnPenBlue = 0
			lnFillRed = 210
			lnFillGreen = 210
			lnFillBlue = 210
		do InsertShape with lcReport, lnHeaderBand, '', ;
			 tnWidth1-1.3, tnHeadHeight+.35,  lnHeader-.16, tnMargin+.26, 'Left', ;
			.f., '', '','6','',lnPenRed ,lnPenGreen,lnPenBlue ,lnFillRed,;
			lnFillGreen ,lnFillBlue,0
	Endif
	do InsertField with lcReport, lnHeaderBand, pcColumn, tnWidth1, ;
		tnHeadHeight, lnHeader, tnMargin , '2', .f.,'','',6,1
EndFor
tnMargin = tnMargin + 5 
do InsertLine  with lcReport, lnDetailBand, .165, lnDetail-1.2 , tnMargin ,2.2,3
tnMargin = tnMargin + (5 * (31-ndiames))
do InsertLine  with lcReport, lnDetailBand, .165, lnDetail-.8 , tnMargin ,2.2,3
do InsertLine  with lcReport, lnHeaderBand, .165, lnHeader-1 , tnMargin ,2.5,3

*do InsertLine  with lcReport, lnDetailBand, 160, lnDetail, tnMargin
return
*****************************
 Function InsertLastRowPage
*****************************
do InsertLine  with lcReport, lnDetailBand, 169, lnDetail-.9 , 0,.2,3
do InsertLine  with lcReport, lnDetailBand, .165, lnDetail-.9 , 0 ,2.2,3
tnMargin = 9
ndiames = val(left(dtoc(GoMonth(ctod('1/'+tcmesano),1)-1),2))
for lncolumn  = 1 to ndiames
	pcColumn = padc(transform(lncolumn,'@Z 99'),6)
	tnWidth1 = 6
	tnMargin = tnMargin + 5
	do InsertLine  with lcReport, lnDetailBand, .165, lnDetail-.9 , tnMargin ,2.2
	ndsemana = str(lncolumn,2)+'/'+tcmesano
	If Inlist(dow(ctod(ndsemana)),1,7)
			lnPenRed = 0
			lnPenGreen = 0
			lnPenBlue = 0
			lnFillRed = 210
			lnFillGreen = 210
			lnFillBlue = 210
		do InsertShape with lcReport, lnDetailBand, '', ;
			 tnWidth1-1.3, 2.1, lnDetail-.18, tnMargin+.28, 'Left', ;
			.f., '', '','6','',lnPenRed ,lnPenGreen,lnPenBlue ,lnFillRed,;
			lnFillGreen ,lnFillBlue,0
	Endif
	do InsertField with lcReport, lnDetailBand, pcColumn, tnWidth1, ;
		2, lnDetail, tnMargin , '2', .f.,'','',6,1
EndFor
tnMargin = tnMargin + 5 
do InsertLine  with lcReport, lnDetailBand, .165, lnDetail-1 , tnMargin ,2.2,3
tnMargin = tnMargin + (5 * (31-ndiames))
do InsertLine  with lcReport, lnDetailBand, .165, lnDetail-1 , tnMargin ,2.2,3
do InsertLine  with lcReport, lnDetailBand, 169, lnDetail+1.2 , 0,.2,3

tnMargin = 1

lcLegenda = 'Lotes de Ensaio'
do InsertShape with lcReport,  lnDetailBand, '', ;
	 2, 1.8, lnDetail+3, tnMargin, 'Left', ;
	.f., '', '','6','',-1 ,-1,-1 ,249,251,145,0
do InsertField with lcReport,  lnDetailBand, ;
	'"'+lcLegenda+'"', len(lcLegenda), 1, lnDetail+3, tnMargin+2.5

tnMargin = tnMargin + 13
 	
lcLegenda = 'Perda de Produção / Ensaio'
do InsertShape with lcReport,  lnDetailBand, '', ;
	 2, 1.8, lnDetail+3, tnMargin, 'Left', ;
	.f., '', '','6','',-1 ,-1,-1 ,248,239 ,239,0
do InsertField with lcReport,  lnDetailBand, ;
	'"'+lcLegenda+'"', len(lcLegenda), 1, lnDetail+3, tnMargin+2.5
	
tnMargin = tnMargin + 20
lcLegenda = 'Queda de Energia'
do InsertShape with lcReport,  lnDetailBand, '', ;
	 2, 1.8, lnDetail+3, tnMargin, 'Left', ;
	.f., '', '','6','',-1 ,-1,-1 ,230,230,255,0
do InsertField with lcReport,  lnDetailBand, ;
	'"'+lcLegenda+'"', len(lcLegenda), 1, lnDetail+3,tnMargin+2.5
	
tnMargin = tnMargin + 15
lcLegenda = 'Manutenção'
do InsertShape with lcReport,  lnDetailBand, '', ;
	 2, 1.8, lnDetail+3, tnMargin, 'Left', ;
	.f., '', '','6','',-1 ,-1,-1 ,255,0 ,0,0
do InsertField with lcReport,  lnDetailBand, ;
	'"'+lcLegenda+'"', len(lcLegenda), 1, lnDetail+3, tnMargin+2.5

tnMargin = tnMargin + 12
lcLegenda = 'Texturação'
do InsertShape with lcReport,  lnDetailBand, '', ;
	 2, 1.8, lnDetail+3, tnMargin, 'Left', ;
	.f., '', '','6','',-1 ,-1,-1 ,234,255 ,255,0
do InsertField with lcReport,  lnDetailBand, ;
	'"'+lcLegenda+'"', len(lcLegenda), 1, lnDetail+3, tnMargin+2.5

tnMargin = tnMargin + 12
lcLegenda = 'Reserva Técnica'
do InsertShape with lcReport,  lnDetailBand, '', ;
	 2, 1.8, lnDetail+3, tnMargin, 'Left', ;
	.f., '', '','6','',-1 ,-1,-1 ,183,254 ,158,0
do InsertField with lcReport,  lnDetailBand, ;
	'"'+lcLegenda+'"', len(lcLegenda), 1, lnDetail+3, tnMargin+2.5

return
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



