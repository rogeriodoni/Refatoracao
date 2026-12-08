Paramet tcColumn, tcHeader, tcSubHead, tcOutput, tnMargin, tcEmpresa
Private lcKey, lcXTab, lcIndex, lcAlias, lcOutput, lnMargin, lcField1, lcField2, lcField3, ;
		lcTotals, lcReport, lnWidth1, lnWidth2, lnTotColumns, lnCurrSelect
Private pcHeader, pcSubHead, paColumns, pcColumn, pnColsPerPage, pnTotalHPages, pcVertKey, ;
		plDoneVert, pnHPage, pcEmpresa, pcLargLin, pnTit

#Define cnMAX_COL_WIDTH  6
#Define ccTOTALS         'TOT'

pnTit = 7 && Número de Caracteres dos Títulos das Colunas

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
pcSubHead = Iif(Type('tcSubHead') = 'C', tcSubHead, '')
pcColumn  = Iif(Type('tcColumn')  = 'C', tcColumn,  '')
lnMargin  = Iif(Type('tnMargin')  = 'N', tnMargin,  0 )
pcEmpresa = Iif(Type('tcEmpresa') = 'C', tcEmpresa, '')

lcAlias  = Alias()  && csReport
lcField1 = Field(1) && Emps 	c(03)
lcField2 = Field(2) && Titulos 	c(10)
lcField3 = Field(3) && Valores 	n(12,2)

Select &lcField2. ;
  From (lcAlias) ;
 Where !IsEmpty(&lcField2) ;
  Into Array paColumns ;
 Group By 1

lnTotColumns = _Tally
Dimension paColumns[lnTotColumns]

* Cria um Cursor Para o Cross-Table Porque Precisa Adicionar os Registros
* (Ignora os Registros com o Primeiro Campo em Branco Pois Precisa que
* Exista um Correspondente Para Executar o Cross-Table)
lnCurrSelect = Select()

Select 0
lcCursor = CreateUniqueAlias()
lcXTab   = CreateUniqueAlias()

Select &lcField1., ;
	   &lcField2., ;
	   &lcField3., ;
	   '1' as Sort ;
  From (lcAlias) ;
 Where !IsEmpty(&lcField1) ;
  Into Cursor csCursor
Use DBF('csCursor') Again Alias (lcXTab) In 0
Use In csCursor

* Criando os Totais Por Linha do Arquivo
lcTotals = CreateUniqueAlias()

* Adiciona uma Linha em Branco Antes da Linha de Totais
Insert Into (lcXTab) (SORT) values ('8')

* Criando os Totais Por Coluna do Arquivo
Select ccTOTALS as &lcField1, ;
	   &lcField2, ;
	   Sum(&lcField3) as &lcField3, ;
	   '9' as SORT ;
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

Store 02.2 to lnWidth1  && Largura da Primeira Coluna
Store 03.2 to lnWidth2  && Largura da Segunda Coluna em Diante && 03.2 
Store 00.6 to lnWidth3  && Espaço Entre as Colunas
Store 74.5 to pcLargLin && Largura das Linhas do Report

pnColsPerPage = CreateReport(lcReport, ;
							 lnWidth1, ;
							 Min(lnWidth2, cnMAX_COL_WIDTH), ;
							 lcOutput = 'TO FILE', ;
							 Iif(lnWidth2 > cnMAX_COL_WIDTH, 4, 3), ;
							 lnMargin)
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
* Retorno:			O Número de Colunas Por Página.
*==============================================================================

Function CreateReport
Paramet tcReport, tnWidth1, tnWidth2, tlText, tnHeadHeight, tnMargin
Private lnCurrSelect, lcReport, lnRepWidth, lnHeader, lnDetail, lnHeaderBand, lnDetailBand, ;
		lnHPos, lnColumn, lcPicture, lnWidth, pnVPosFactor, pnHFieldFactor, pnHTextFactor, ;
		pnHPosFactor, pnWFieldFactor, pnWTextFactor
* Criando o Report
lnCurrSelect = Select()
Create Report (tcReport) From (alias())
Select 0
lcReport = CreateUniqueAlias()
Use (tcReport + '.FRX') Alias (lcReport) Exclusive
Zap

#Define ccFONT   'Arial'
#Define cnSIZE   8
#Define cnFACTOR 10000.0000/(12 * 18)

pnVPosFactor   = 0740.7407
pnHFieldFactor = 0740.7407
pnHTextFactor  = 0740.7407
pnHPosFactor   = 1388.8889
pnWFieldFactor = 1388.8889
pnWTextFactor  = 1388.8889
Select (lcReport)

lnRepWidth   = 74
lnHeader     = 7.8
lnDetail     = lnHeader + tnHeadHeight + 4
lnHeaderBand = 3
lnDetailBand = 6

* Insere o Cabeçalho do Relatório
do InsereCabecalho

do InsertLine With lcReport, lnDetailBand, 0, lnDetail + 1.8, tnMargin
Replace SUPEXPR with "SORT = '9'", NOREPEAT with .T.

* Coloca a Primeira Coluna no Report
do InsertField with lcReport, lnHeaderBand, 'pcColumn', tnWidth1, ;
					tnHeadHeight-0.5, lnHeader+4, tnMargin, 'Center', .t., '', '', 3, cnSize
do InsertField with lcReport, lnDetailBand, 'iif(plDoneVert, "", Evaluate(field(1)))', ;
					tnWidth1, tnHeadHeight, lnDetail+2.4, tnMargin, 'Left', .f., '', '', 1, cnSize

lnHPos = tnMargin + tnWidth1
* Coloca as Demais Colunas no Report
lnColumn  = 1
lcPicture = '"9999,999"'
Do While lnHPos + tnWidth2 < lnRepWidth
	do InsertField With lcReport, lnHeaderBand, 'GetColumn(' + Ltrim(Str(lnColumn)) + ')', ;
						tnWidth2+1, tnHeadHeight-0.5, lnHeader+4, lnHPos, 'Center', .f., '', '', 3, cnSize - 1

	lcPrWh = 'Seek(Subs(Evaluate(Field(2)),1,2), "csTitulos", "Ordem") .And. (Subs(csTitulos.FPags,1,2)#"Z_")'
	do InsertField With lcReport, lnDetailBand, 'GetCell(' + Ltrim(Str(lnColumn)) + ')', ;
						tnWidth2+1, tnHeadHeight-1, lnDetail+2.5, lnHPos, 'Right', .f., '', ;
						lcPicture, 0, cnSize, 'N', 'GetWhen(' + Ltrim(Str(lnColumn)) + ')="NORMAL"'

	lcPrWh = 'Seek(Subs(Evaluate(Field(2)),1,2), "csTitulos", "Ordem") .And. (Subs(csTitulos.FPags,1,2)="Z_")'
	do InsertField With lcReport, lnDetailBand, 'GetCell(' + Ltrim(Str(lnColumn)) + ')', ;
						tnWidth2+1, tnHeadHeight-1, lnDetail+2.5, lnHPos, 'Right', .f., '', ;
						lcPicture, 1, cnSize, 'N', 'GetWhen(' + Ltrim(Str(lnColumn)) + ')="NEGRITO"'

	lnHPos   = lnHPos + tnWidth2 + lnWidth3
	lnColumn = lnColumn + 1
Enddo While lnHPos + tnWidth2 < lnRepWidth

do InsertField with lcReport, lnDetailBand, 'NewRow()', tnWidth2, 1, lnDetail, ;
	lnHPos, 'Right', .f., ''

lnWidth = lnHPos - 1 - tnMargin
Replace WIDTH With lnWidth * pnWFieldFactor For WIDTH=0 And !InList(OBJTYPE, 1, 9, 18, 21)
lnWidth = lnHPos - 1
Locate for EXPR = '"Página: "'
Replace HPOS with (lnWidth - 7.6667) * pnHPosFactor
Locate for EXPR = 'Padl(Alltrim(Str(_pageno,4,0)),4,"0")'
Replace HPOS with (lnWidth - 3) * pnHPosFactor

do InsertTrailer with lcReport
If 'Visual' $ version()
	do InsertDE with lcReport
Endif 'Visual' $ version()
Use
Select (lnCurrSelect)
Return lnColumn - 1
*==============================================================================


*==============================================================================
Function InsertHeader
*==============================================================================
Parameters tcReport
Insert Into (tcReport) ;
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
	Values ;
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
Function InsertTrailer
*==============================================================================
Parameters tcReport
Insert Into (tcReport) ;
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
	Values ;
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
Return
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
Function InsertField
*==============================================================================
Paramet tcReport, tnBand, tcExpression, tnWidth, tnHeight, tnVPos, tnHPos, ;
		tcAlign, tlStretch, tcStyle, tcPicture, tcEstilodaFonte, tcTamanhodaFonte, ;
		tcTipoDados, tcPrintWhen

Private lnAlign, lcPicture, lcStyle, lnWidth, lnVPos, lnHPos

Do Case
	Case Type('tcAlign')#'C' Or IsEmpty(tcAlign) Or tcAlign='Left'
		lnAlign = 0
	Case tcAlign = 'Right'
		lnAlign = 1
	OtherWise
		lnAlign = 2
EndCase
Insert Into (tcReport) ;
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
		FILLCHAR, ;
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
		SUPEXPR, ;
		SPACING) ;
	Values ;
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
		iif(IsEmpty(tcTipoDados), 'C', tcTipoDados), ;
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
		Iif(IsEmpty(tcPrintWhen), '', tcPrintWhen), ;
		0)
Return
*==============================================================================

*==============================================================================
Function InsertText
*==============================================================================
Paramet tcReport, tnBand, tcExpression, tnWidth, tnHeight, tnVPos, tnHPos, ;
		tcAlign, tcStyle, tcEstilodaFonte, tcTamanhodaFonte
Private lnAlign, lcStyle, lnWidth, lnVPos, lnHPos

Do Case
	Case Type('tcAlign')#'C' Or IsEmpty(tcAlign) Or tcAlign='Left'
		lnAlign = 0
	Case tcAlign = 'Right'
		lnAlign = 1
	OtherWise
		lnAlign = 2
EndCase
lcStyle = Iif(IsEmpty(tcStyle), '', tcStyle)
lnWidth = tnWidth * pnWTextFactor
lnVPos  = tnVPos  * pnVPosFactor + tnBand * cnFACTOR
lnHPos  = tnHPos  * pnHPosFactor
Insert Into (tcReport) ;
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
	Values ;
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
Return
*==============================================================================

*==============================================================================
Function InsertBand
*==============================================================================
Paramet tcReport, tnBand, tcBand, tnHeight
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
	Values ;
		('WINDOWS', ;
		sys(2015), ;
		9, ;
		lnCode, ;
		(tnHeight * pnVPosFactor) + ((tnBand - 1) * cnFACTOR))
Return
*==============================================================================


*==============================================================================
Function InsertLine
*==============================================================================
Parameters  tcReport, tnBand, tnWidth, tnVPos, tnHPos
Insert Into (tcReport) ;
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
	Values ;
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
Return
*==============================================================================

*==============================================================================
function InsertShape
*==============================================================================
paramet tcReport, ;
		tnBand, ;
		tlFloat,;
		tlTop,;
		tnWidth, ;
		tnHeight, ;
		tnVPos, ;
		tnHPos, ;
		tnPenRed,;
		tnPenGreen,;
		tnPenBlue,;
		tnFillRed,;
		tnFillGreen,;
		tnFillBlue,;
		tnPenSize,;
		tnPenPat,;
		tnFillPat,;
		tnMode,;
		tnOffSet
		
private lnWidth, ;
		lnVPos, ;
		lnHPos

insert into (tcReport) ;
		(PLATFORM, ;
		UNIQUEID, ;
		OBJTYPE, ;
		OBJCODE, ;
		HEIGHT, ;
		WIDTH, ;
		VPOS, ;
		HPOS, ;
		PENRED, ;
		PENGREEN, ;
		PENBLUE, ;
		FILLRED, ;
		FILLGREEN, ;
		FILLBLUE, ;
		PENSIZE,;
		PENPAT,;
		FILLPAT,;
		MODE, ;
		TOP, ;
		OFFSET,;
		SUPALWAYS,;
		SUPOVFLOW,;
		SUPRPCOL,;
		SUPGROUP,;
		SUPVALCHNG ) ;
	values ;
		('WINDOWS', ;
		sys(2015), ;
		7, ;
		4, ;
		tnHeight * pnHFieldFactor, ;
		tnWidth  * pnWFieldFactor, ;
		(tnVPos  * pnVPosFactor) + ((tnBand - 1) * cnFACTOR), ;
		tnHPos   * pnHPosFactor, ;
		tnPENRED, ;
		tnPENGREEN, ;
		tnPENBLUE, ;
		tnFILLRED, ;
		tnFILLGREEN, ;
		tnFILLBLUE, ;
		tnPENSIZE,;
		tnPENPAT,;
		tnFILLPAT, ;
		0, ;
		tlTop, ;
		tnOFFSET, ;
		.T., ;
		.F., ;
		3, ;
		0, ;
		.f.)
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
Function CreateUniqueAlias
Private lcAlias
lcAlias = sys(2015)
Do While Used(lcAlias)
	lcAlias = sys(2015)
Enddo While Used(lcAlias)
Return lcAlias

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
Function NumericPicture
Parameters tnWidth
Private lcPicture
lcPicture = '9'
Do While Len(lcPicture) < tnWidth
	If Mod(Len(lcPicture) + 1, 4) = 0
		lcPicture = '9,' + lcPicture
	Else
		lcPicture = '9' + lcPicture
	Endif Mod(Len(lcPicture) ...
Enddo While Len(lcPicture) < tnWidth
Return lcPicture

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
Function GetColumn
Parameters tnColumn
Private lnColumn, lcRet

lnColumn = (pnHPage * pnColsPerPage) + tnColumn
lcRet = Iif(lnColumn > Alen(paColumns), '', paColumns[lnColumn])
If !IsEmpty(lcRet)
	lcRet = Iif(paColumns[lnColumn]=ccTotals, '', ;
			Iif(Seek(Subs(paColumns[lnColumn],1,2), 'csTitulos', 'Ordem'), ;
			Iif(Subs(csTitulos.FPags,1,2)='Z_', csTitulos.Formas, Substr(csTitulos.FPags, 1, pnTit)), '?'))
Endif
Return lcRet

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
Function GetCell
Paramet tnColumn
Private lnColumn, luReturn, lnRecno, lcXTab1, lcXTab2

lnColumn = (pnHPage * pnColsPerPage) + tnColumn
If (lnColumn > Alen(paColumns)) .Or. plDoneVert
	luReturn = ''
Else
	lnRecno = recno()
	lcXTab1 = evaluate(field(1))
	lcXTab2 = paColumns[lnColumn]
	Do Case
		Case Sort = '8'
			luReturn = ''
		Case Seek(Iif(Trim(lcXTab1)=ccTOTALS, '9', '1') + lcXTab1 + lcXTab2)
			luReturn = Evaluate(Field(3))
		OtherWise
			luReturn = 0
			Go lnRecno
	EndCase
Endif lnColumn > Alen(paColumns) ...
Return luReturn

*==============================================================================
* Function:			GetWhen
* Parameters:		tnColumn - the column number
*==============================================================================
Function GetWhen
Parameters tnColumn
Private lnColumn, lcRet

lnColumn = (pnHPage * pnColsPerPage) + tnColumn
lcRet = Iif(lnColumn > Alen(paColumns), '', paColumns[lnColumn])
If !IsEmpty(lcRet)
	lcRet = 'NORMAL'
	If paColumns[lnColumn]=ccTotals
		lcRet = 'NEGRITO'
	Else
		If Seek(Subs(paColumns[lnColumn],1,2), 'csTitulos', 'Ordem')
			If Subs(csTitulos.FPags,1,2)='Z_'
				lcRet = 'NEGRITO'
			Endif
		Endif	
	Endif	
Endif
Return lcRet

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
Function NewPage
pnHPage    = ((_pageno - 1) % pnTotalHPages)
plDoneVert = .F.
If pnHPage = 0
	pcVertKey = Evaluate(Key(Val(Sys(21))))
Else
	Seek pcVertKey
Endif pnHPage = 0
Return ''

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
Function NewRow
Private lcField, lcValue

lcField = Field(1)
lcValue = Evaluate(lcField)
Scan While &lcField = lcValue
EndScan While &lcField = lcValue
If Eof() and pnHPage + 1 < pnTotalHPages
	plDoneVert = .T.
	Seek pcVertKey
Else
	Skip -1
Endif Eof() ...
Return ''
*===========================================================================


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
do InsertLine with lcReport, lnHeaderBand, pcLargLin, 1, tnMargin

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
					tnHeadHeight, 2, tnMargin + (lnRepWidth - 11), 'Left', '', 3, 10
do InsertField with lcReport, lnHeaderBand, 'Padl(Alltrim(Str(_pageno,4,0)),4,"0")', 3, ;
					tnHeadHeight, 2, tnMargin + (lnRepWidth - 07), 'Left', .T., '', '', 3, 10

* Inserir Linha ABaixo da Data/Empresa/Página (#2)
do InsertLine with lcReport, lnHeaderBand, pcLargLin, 4.6, tnMargin

* Insere o Título do Relatório
do InsertField with lcReport, lnHeaderBand, "iif(type('pcHeader') = 'C', trim(pcHeader), '')", 0, ;
					tnHeadHeight, 5.5, tnMargin, 'Center', .T., 'C', '"@I"', 3, 14
do InsertField with lcReport, lnHeaderBand, "iif(type('pcSubHead') = 'C', trim(pcSubHead), '')", 0, ;
					tnHeadHeight-0.5, 8.6, tnMargin, 'Center', .T., 'C', '"@I"', 3, 10

* Inserir Linha Acima dos Cabeçalhos das Colunas (#3)
do InsertLine  with lcReport, lnHeaderBand, pcLargLin, 11, tnMargin

* Inserir Linha Abaixo dos Cabeçalhos das Colunas (#4)
do InsertLine  with lcReport, lnHeaderBand, pcLargLin, 14, tnMargin

* Inserir Linha No Rodapé (#4)
do InsertLine  with lcReport, lnHeaderBand, pcLargLin+1, 22, tnMargin
Replace SUPEXPR with "SORT # '9'", NOREPEAT with .T.

Return
*===========================================================================