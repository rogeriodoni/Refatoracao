*==============================================================================
* MENU.PRG - Menu principal com a MESMA estrutura do menu legado (sigmen.prg)
* GERADO por scratchpad\menu_gen\GerarMenu.ps1 - nao editar o bloco gerado a mao;
* ajustar o gerador e gerar de novo. Rotinas Abrir*, SairSistema e afins (fim do
* arquivo) vieram do menu anterior e sao preservadas pelo gerador.
*   - DO FORM <tela> do legado -> MenuAbrirTela_4c("<TELA>"[, args]): abre a tela
*     migrada ou avisa que ainda nao foi migrada
*   - menus dinamicos (SigCdOpe/SigOpOpe/SigCdOpd/SigSyCcb) lidos do SQL Server
*   - menu extra "Testes": telas migradas que nao estao no menu legado
*==============================================================================

PROCEDURE CriarMenuPrincipal()
    SET SYSMENU TO
    SET SYSMENU AUTOMATIC
    = Menu_4c_SISTEMA()
    = Menu_4c_ESTOQUE()
    = Menu_4c_FINANCEIRO()
    = Menu_4c_PRODUCAO()
    = Menu_4c_CADASTRO()
    = Menu_4c_CONSULTA()
    = Menu_4c_RELATORIOS()
    = Menu_4c_CRM()
    = Menu_4c_UTILITARIO()
    *-- legado define Menu_4c_PESSOAL mas nao o chama: o pad "Pessoais" nao aparece
    = MenuTestes_4c()
    ACTIVATE MENU _MSYSMENU NOWAIT
ENDPROC

Procedure Menu_4c_SISTEMA
	Local lc_2H911BBEH
	lc_2H911BBEH = 'SISTEMA'

	Define Pad (lc_2H911BBEH) of _MSysMenu Prompt '\<4Control'  Key alt+s
	On Pad (lc_2H911BBEH) of _MSysMenu Activate Popup (lc_2H911BBEH)
	Define Popup (lc_2H911BBEH) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If MenuChecaQtEmp_4c()
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEH, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEH ) Prompt 'Muda \<Empresa'  Key ctrl+e Skip For wexist('sigtpsen') Or (!Wexist([CLASSOPPEN]) And _Screen.FormCount > 1) Or (Wexist([CLASSOPPEN]) And _Screen.FormCount > 2) && Tiago - 07/03/2016 - Alterei novamente para checar se o 4alerta esta ativo - _Screen.FormCount > 1
		On Selection Bar _ContN2 of ( lc_2H911BBEH ) DO MenuAbrirTela_4c WITH "SIGTPSEN"
		_BarN2 = .T.
	Endif 
	
	If fChecaAcesso('SIGMDSEN')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEH, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEH ) Prompt 'Muda Se\<nha'  Key CTRL+N Skip For WExist('sigmdsen') Or (!Wexist([CLASSOPPEN]) And _Screen.FormCount > 1) Or (Wexist([CLASSOPPEN]) And _Screen.FormCount > 2) &&  Tiago - 07/03/2016 - Alterei novamente para checar se o 4alerta esta ativo - _Screen.FormCount > 1
		On Selection Bar _ContN2 of ( lc_2H911BBEH ) DO MenuAbrirTela_4c WITH "SIGMDSEN"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SENHA')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEH, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEH ) Prompt 'Muda \<Usu' + CHR(225) + 'rio'  Key ctrl+u Skip For WExist('sigtpsen') Or (!Wexist([CLASSOPPEN]) And _Screen.FormCount > 1) Or (Wexist([CLASSOPPEN]) And _Screen.FormCount > 2) && Tiago - 07/03/2016 - Alterei novamente para checar se o 4alerta esta ativo - _Screen.FormCount > 1
		On Selection Bar _ContN2 of ( lc_2H911BBEH ) DO MenuAbrirTela_4c WITH "SIGTPSEN", .T.
		_BarN2 = .T.
	Endif 

	=MenuDiv_4c_2h911bbeh(@Lc_2h911bbeh)

	If fChecaAcesso('FERRAMENTA')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEH, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEH ) Prompt 'So\<bre o Sistema'  Skip For WExist('SigVers')
		On Selection Bar _ContN2 of ( lc_2H911BBEH ) DO MenuAbrirTela_4c WITH "SIGVERS"
		_BarN2 = .T.
	Endif 

	_ContN2 = _ContN2 + 1
	= MenuChecarSub_4c(@lc_2H911BBEH, @_ContN2)
	Define Bar _ContN2 of ( lc_2H911BBEH ) Prompt '\<Sair'  Key ctrl+x Skip For (!Wexist([CLASSOPPEN]) And _Screen.FormCount > 1) Or (Wexist([CLASSOPPEN]) And _Screen.FormCount > 2)
	On Selection Bar _ContN2 of ( lc_2H911BBEH ) DO SairSistema
	_BarN2 = .T.
EndProc
Procedure Menu_4c_ESTOQUE


Local lc_2H911BBEI
lc_2H911BBEI = 'OPERACIONAL'

If fChecaAcesso('OPERACIONAL')
	Define Pad (lc_2H911BBEI) of _MSysMenu Prompt '\<Operacional'  Key alt+o
	On Pad (lc_2H911BBEI) of _MSysMenu Activate Popup (lc_2H911BBEI)
	Define Popup (lc_2H911BBEI) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If fChecaAcesso('INATIVAS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es Inativas'


		Local lc_2H911BBEJ
		lc_2H911BBEJ = 'SMINAT'
		On Bar _ContN2 of ( lc_2H911BBEI ) Activate Popup ( lc_2H911BBEJ )
		Define Popup ( lc_2H911BBEJ ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If !Used('SigCdOpe')
			= MenuAbrirTabela_4c('SigCdOpe')
			_Abriu = .T.
		Else
			_Abriu = .F.
		Endif

		Select SigCdOpe
		Set Order to submenus
		_Cont = 0
		Scan For SigCdOpe.menus<>' ' and SigCdOpe.opeinatvs = 1
			If fChecaAcesso( padl( SigCdOpe.ndopes, 8, '0') )

				_ContN3 = _ContN3 + 1
				= MenuChecarSub_4c(@lc_2H911BBEJ, @_ContN3)

				lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

				_Cont = _Cont + 1
				Define Bar _ContN3 of ( lc_2H911BBEJ ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp')
				On Selection Bar _ContN3 of ( lc_2H911BBEJ ) DO MenuModMov_4c WITH Upper(Prompt())

				_BarN3 = .T.
			Endif 
		Endscan
		If _Abriu
			Use In SigCdOpe
		Endif

	Endif 

	If fChecaAcesso('INATIVAS')
		=MenuDiv_4c_2h911bbei(@Lc_2h911bbei)
	EndIf
	
	_ContN2 = _ContN2 + 1
	= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
		_ContN2 = _ContN2 - 1
	If !Used('SigCdOpe')
		= MenuAbrirTabela_4c('SigCdOpe')
		_Abriu = .T.
	Else
		_Abriu = .F.
	EndIf
	
	llPossuiMacro = .F.
	Select SigCdOpe
	Set Order to submenus
	_Cont = 0
	Scan For InList(SigCdOpe.menus,'SISTEMA','OPERACIONA') And SigCdOpe.ChkMacro = 1
		llSubMenu = iif(Empty(SUBMENUS),.T.,fChecaAcesso('_'+Upper(SUBMENUS)))
		llAceEmp = ( Empty(SigCdOpe.EmpLancs) Or SigCdOpe.EmpLancs = go_4c_Sistema.cCodEmpresa )
		llAceOpe = SigCdOpe.opeinatvs <> 1
		
		If (Not Empty(SUBMENUS) Or fChecaAcesso( padl( SigCdOpe.ndopes, 8, '0') ) ) And llSubMenu And llAceEmp And llAceOpe
			
			Local lc_2H911BBEK
			lc_2H911BBEK = '_' + StrTran(Alltrim(SUBMENUS)+Transform(Recno(),'@L 9999'),' ','_' + Chr(222) + '_')
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
			_BarN2 = .T.
			If Empty(SUBMENUS)
				_Cont = _Cont + 1
				llPossuiMacro = .T.
				lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

				Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp') 
				On Selection Bar _ContN2 of ( lc_2H911BBEI ) DO MenuModMov_4c WITH Upper(Prompt()), (SigCdOpe.ChkMacro = 1)
			Else
				Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt Proper( SUBMENUS )
				On Bar _ContN2 of ( lc_2H911BBEI ) Activate Popup ( lc_2H911BBEK )
				Define Popup ( lc_2H911BBEK ) Margin Shadow 
				_Cont = 0
				_BarN3 = .F.
				_ContN3 = 0
				_Men = MENUS
				_SMn = SUBMENUS
				Do While MENUS=_Men .and. SUBMENUS=_SMn .and. !Eof()
					_MnuNome2 = Alltrim(SUBMENUS) + Alltrim(Str(2))
					llAceEmp = ( Empty(SigCdOpe.EmpLancs) Or SigCdOpe.EmpLancs = go_4c_Sistema.cCodEmpresa )
			        llAceOpe = SigCdOpe.opeinatvs <> 1
					If fChecaAcesso( padl( SigCdOpe.ndopes, 8, '0' ) ) And llAceEmp And llAceOpe

						_ContN3 = _ContN3 + 1
						= MenuChecarSub_4c(@lc_2H911BBEK, @_ContN3)

						_Cont = _Cont + 1
						llPossuiMacro = .T.				
						lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

						Define Bar _ContN3 of ( lc_2H911BBEK ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp')
						On Selection Bar _ContN3 of ( lc_2H911BBEK ) DO MenuModMov_4c WITH Upper(Prompt())
						_BarN3 = .T.
					Endif 
					Skip
				Enddo
				If !Eof()
					Skip - 1
				Endif
			Endif
		Endif 
	EndScan
	
	If llPossuiMacro
		=MenuDiv_4c_2h911bbei(@Lc_2h911bbei)
	EndIf
		
	Select SigCdOpe
	Set Order to submenus
	_Cont = 0
	Scan For InList(SigCdOpe.menus,'SISTEMA','OPERACIONA') And SigCdOpe.ChkMacro <> 1                                                            
		llSubMenu = iif(Empty(SUBMENUS),.T.,fChecaAcesso('_'+Upper(SUBMENUS)))
		llAceEmp = ( Empty(SigCdOpe.EmpLancs) Or SigCdOpe.EmpLancs = go_4c_Sistema.cCodEmpresa )
		llAceOpe = SigCdOpe.opeinatvs <> 1
		If (Not Empty(SUBMENUS) Or fChecaAcesso( padl( SigCdOpe.ndopes, 8, '0') ) ) And llSubMenu And llAceEmp And llAceOpe

			Local lc_2H911BBEK
			lc_2H911BBEK = '_' + StrTran(Alltrim(SUBMENUS)+Transform(Recno(),'@L 9999'),' ','_' + Chr(222) + '_')
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
			_BarN2 = .T.
			If Empty(SUBMENUS)
				_Cont = _Cont + 1
				
				lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

				Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp') 
				On Selection Bar _ContN2 of ( lc_2H911BBEI ) DO MenuModMov_4c WITH Upper(Prompt())
			Else
				Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt Proper( SUBMENUS )
				On Bar _ContN2 of ( lc_2H911BBEI ) Activate Popup ( lc_2H911BBEK )
				Define Popup ( lc_2H911BBEK ) Margin Shadow 
				_Cont = 0
				_BarN3 = .F.
				_ContN3 = 0
				_Men = MENUS
				_SMn = SUBMENUS
				Do While MENUS=_Men .and. SUBMENUS=_SMn .and. !Eof()
					_MnuNome2 = Alltrim(SUBMENUS) + Alltrim(Str(2))
					llAceEmp = ( Empty(SigCdOpe.EmpLancs) Or SigCdOpe.EmpLancs = go_4c_Sistema.cCodEmpresa )
			        llAceOpe = SigCdOpe.opeinatvs <> 1
					If fChecaAcesso( padl( SigCdOpe.ndopes, 8, '0' ) ) And llAceEmp And llAceOpe

						_ContN3 = _ContN3 + 1
						= MenuChecarSub_4c(@lc_2H911BBEK, @_ContN3)

						_Cont = _Cont + 1

						lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

						Define Bar _ContN3 of ( lc_2H911BBEK ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp')
						On Selection Bar _ContN3 of ( lc_2H911BBEK ) DO MenuModMov_4c WITH Upper(Prompt())
						_BarN3 = .T.
					Endif 
					Skip
				Enddo
				If !Eof()
					Skip - 1
				Endif
			Endif
		Endif 
	Endscan
	
	If _Abriu
		Use In SigCdOpe
	Endif

	If fChecaAcesso('SIGMEFIS')
		=MenuDiv_4c_2h911bbei(@Lc_2h911bbei)

		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt 'Impressora \<Fiscal'  Skip For WExist('SIGMEFIS')
		On Selection Bar _ContN2 of ( lc_2H911BBEI ) DO MenuAbrirTela_4c WITH "SIGMEFIS"
		_BarN2 = .T.
	Endif 
	
	If fChecaAcesso('INVENTARIO')
		=MenuDiv_4c_2h911bbei(@Lc_2h911bbei)
	Endif 

	If fChecaAcesso('INVENTARIO')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt '\<Invent' + CHR(225) + 'rio'


		Local lc_2H911BBEX
		lc_2H911BBEX = 'INVENTARIO'
		On Bar _ContN2 of ( lc_2H911BBEI ) Activate Popup ( lc_2H911BBEX )
		Define Popup ( lc_2H911BBEX ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdBal')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt '\<Processo'  Skip For WExist('SigCdBal')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGCDBAL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdInt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt '\<Tratamento'  Skip For WExist('SigCdInt')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGCDINT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReIfv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt '\<Relat' + CHR(243) + 'rios Fechamento'  Skip For WExist('SigReIfv')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGREIFV"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReAiv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt 'Analise de Invent' + CHR(225) + 'rios'  Skip For WExist('SigReAiv')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGREAIV"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDCNL')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt 'Contagem de Produtos por Localiza' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGCDCNL')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGCDCNL"
			_BarN3 = .T.
		Endif
		
	Endif 

	If fChecaAcesso('COMPRAS')
		=MenuDiv_4c_2h911bbei(@Lc_2h911bbei)
	Endif

	If fChecaAcesso('COMPRAS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBEI ) Prompt '\<Compras'

		Local lc_2H911BBEX
		lc_2H911BBEX = 'COMPRAS'
		On Bar _ContN2 of ( lc_2H911BBEI ) Activate Popup ( lc_2H911BBEX )
		Define Popup ( lc_2H911BBEX ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigMvCot')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt '\<Cota' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigMvCot')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGMVCOT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReCtp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt '\<Relat' + CHR(243) + 'rio de Cota' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReCtp')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGRECTP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGPRDIS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt '\<Distribui' + CHR(231) + CHR(227) + 'o de Produtos'  Skip For WExist('SIGPRDIS')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGPRDIS"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGMVDIS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBEX, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBEX ) Prompt 'Distribui' + CHR(231) + CHR(227) + 'o por \<Movimenta' + CHR(231) + CHR(227) + 'o de Produtos'  Skip For WExist('SIGMVDIS')
			On Selection Bar _ContN3 of ( lc_2H911BBEX ) DO MenuAbrirTela_4c WITH "SIGMVDIS"
			_BarN3 = .T.
		Endif 
		
	Endif 
Endif 
ENDPROC

Procedure Menu_4c_FINANCEIRO
Local lc_2H911BBFT
lc_2H911BBFT = 'FINANCEIRO'

If fChecaAcesso('FINANCEIRO')
	Define Pad (lc_2H911BBFT) of _MSysMenu Prompt '\<Financeiro'  Key alt+f
	On Pad (lc_2H911BBFT) of _MSysMenu Activate Popup (lc_2H911BBFT)
	Define Popup (lc_2H911BBFT) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If fChecaAcesso('CAIXA')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'Ca\<ixa'


		Local lc_2H911BBFU
		lc_2H911BBFU = 'CAIXA'
		On Bar _ContN2 of ( lc_2H911BBFT ) Activate Popup ( lc_2H911BBFU )
		Define Popup ( lc_2H911BBFU ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBFU, @_ContN3)
			_ContN3 = _ContN3 - 1
		If !Used('SigCdOpe')
			= MenuAbrirTabela_4c('SigCdOpe')
			_Abriu = .T.
		Else
			_Abriu = .F.
		Endif


		Select SigCdOpe
		Set Order to submenus
		_Cont = 0
		Scan For SigCdOpe.menus = 'CAIXA' And SigCdOpe.OpeInatvs <> 1                                                    
			llSubMenu = iif(Empty(SUBMENUS),.T.,fChecaAcesso('_'+Upper(SUBMENUS)))
			llAceEmp = ( Empty(SigCdOpe.EmpLancs) Or SigCdOpe.EmpLancs = go_4c_Sistema.cCodEmpresa )
			llAceOpe = SigCdOpe.opeinatvs <> 1
			If (Not Empty(SUBMENUS) Or fChecaAcesso( padl( SigCdOpe.Ndopes, 8, '0') ) ) And llSubMenu And llAceEmp And llAceOpe

				Local lc_2H911BBFV
				lc_2H911BBFV = '_' + StrTran(Alltrim(SUBMENUS)+Transform(Recno(),'@L 9999'),' ','_' + Chr(222) + '_')
				_ContN3 = _ContN3 + 1
				= MenuChecarSub_4c(@lc_2H911BBFU, @_ContN3)
				_BarN3 = .T.
				If Empty(SUBMENUS)
					_Cont = _Cont + 1

					lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

					Define Bar _ContN3 of ( lc_2H911BBFU ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp') 
					On Selection Bar _ContN3 of ( lc_2H911BBFU ) DO MenuModMov_4c WITH Upper(Prompt())
				Else
					Define Bar _ContN3 of ( lc_2H911BBFU ) Prompt Proper( SUBMENUS )
					On Bar _ContN3 of ( lc_2H911BBFU ) Activate Popup ( lc_2H911BBFV )
					Define Popup ( lc_2H911BBFV ) Margin Shadow 
					_Cont = 0
					_BarN4 = .F.
					_ContN4 = 0
					_Men = MENUS
					_SMn = SUBMENUS
					Do While MENUS=_Men .and. SUBMENUS=_SMn .and. !Eof()
						_MnuNome2 = Alltrim(SUBMENUS) + Alltrim(Str(20))
						llAceEmp = ( Empty(SigCdOpe.EmpLancs) Or SigCdOpe.EmpLancs = go_4c_Sistema.cCodEmpresa )
				        llAceOpe = SigCdOpe.opeinatvs <> 1
						If fChecaAcesso( padl( SigCdOpe.Ndopes, 8, '0' ) ) And llAceEmp And llAceOpe

							_ContN4 = _ContN4 + 1
							= MenuChecarSub_4c(@lc_2H911BBFV, @_ContN4)

							_Cont = _Cont + 1

							lcDop = Iif(EMPTY(NVL(Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)), "")), Proper(SigCdOpe.Dopes), Alltrim(Substr(SigCdOpe.ConfigGers, 162, 30)))

							Define Bar _ContN4 of ( lc_2H911BBFV ) Prompt lcDop Skip For WExist('FORM_') Or WExist('SigMvExp')
							On Selection Bar _ContN4 of ( lc_2H911BBFV ) DO MenuModMov_4c WITH Upper(Prompt())
							_BarN4 = .T.
						Endif
						Skip
					Enddo
					If !Eof()
						Skip - 1
					Endif
				Endif
			Endif
		Endscan
		If _Abriu
			Use In SigCdOpe
		Endif
	Endif

	If fChecaAcesso('CONTAS')
		=MenuDiv_4c_2h911bbft(@Lc_2h911bbft)
	Endif

	If fChecaAcesso('CONTAS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt '\<Contas Correntes'


		Local lc_2H911BBG8
		lc_2H911BBG8 = 'CCORRENTES'
		On Bar _ContN2 of ( lc_2H911BBFT ) Activate Popup ( lc_2H911BBG8 )
		Define Popup ( lc_2H911BBG8 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigOpInd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBG8, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBG8 ) Prompt '\<Individual'  Skip For wexist('SigOpInd')
			On Selection Bar _ContN3 of ( lc_2H911BBG8 ) DO MenuAbrirTela_4c WITH "SIGOPIND"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGMVCCR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBG8, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBG8 ) Prompt '\<Geral'  Skip For wexist('SIGMVCCR')
			On Selection Bar _ContN3 of ( lc_2H911BBG8 ) DO MenuAbrirTela_4c WITH "SIGMVCCR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpEnc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBG8, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBG8 ) Prompt '\<Encerramento de Contas'  Skip For WExist('SigOpEnc')
			On Selection Bar _ContN3 of ( lc_2H911BBG8 ) DO MenuAbrirTela_4c WITH "SIGOPENC"
			_BarN3 = .T.
		Endif 

	Endif 

	If fChecaAcesso('CHEQUES')
		=MenuDiv_4c_2h911bbft(@Lc_2h911bbft)
	Endif

	If fChecaAcesso('CHEQUES')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'C\<heques'


		Local lc_2H911BBFW
		lc_2H911BBFW = 'CHEQUES'
		On Bar _ContN2 of ( lc_2H911BBFT ) Activate Popup ( lc_2H911BBFW )
		Define Popup ( lc_2H911BBFW ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdLch')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFW ) Prompt '\<Lotes'  Skip For WExist('SigCdLch')
			On Selection Bar _ContN3 of ( lc_2H911BBFW ) DO MenuAbrirTela_4c WITH "SIGCDLCH"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigOpChi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFW ) Prompt '\<Movimento'  Skip For WExist('SigOpChi')
			On Selection Bar _ContN3 of ( lc_2H911BBFW ) DO MenuAbrirTela_4c WITH "SIGOPCHI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdChe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFW ) Prompt '\<Carteira'  Skip For WExist('SigCdChe')
			On Selection Bar _ContN3 of ( lc_2H911BBFW ) DO MenuAbrirTela_4c WITH "SIGCDCHE"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbfw(@Lc_2h911bbfw)

		If fChecaAcesso('SigCdBch')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFW ) Prompt '\<Balan' + CHR(231) + 'o'  Skip For WExist('SigCdBch')
			On Selection Bar _ContN3 of ( lc_2H911BBFW ) DO MenuAbrirTela_4c WITH "SIGCDBCH"
			_BarN3 = .T.
		Endif
	Endif 

	If fChecaAcesso('CARTOES')
		=MenuDiv_4c_2h911bbft(@Lc_2h911bbft)

		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'Cart' + CHR(245) + 'es'

		Local lc_2H911BBFW
		lc_2H911BBFW = 'CARTOES'
		On Bar _ContN2 of ( lc_2H911BBFT ) Activate Popup ( lc_2H911BBFW )
		Define Popup ( lc_2H911BBFW ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SIGOPVDA')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFW ) Prompt 'Gerar Arquivo de \<Vendas'  Skip For WExist('SigOpVda')
			On Selection Bar _ContN3 of ( lc_2H911BBFW ) DO MenuAbrirTela_4c WITH "SIGOPVDA"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGRCVDA')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFW ) Prompt '\<Recep' + CHR(231) + CHR(227) + 'o do Arquivo de Vendas'  Skip For WExist('SIGRCVDA')
			On Selection Bar _ContN3 of ( lc_2H911BBFW ) DO MenuAbrirTela_4c WITH "SIGRCVDA"
			_BarN3 = .T.
		Endif 
		
	Endif 

	If fChecaAcesso('SigCdPgrP')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'Pa\<gamentos'  Skip For WExist('SigCdPgrP') or WExist('SigCdPgrR')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGCDPGR", 'PAG'
		_BarN2 = .T.
	Endif

	If fChecaAcesso('SigCdPgrR')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt '\<Recebimentos'  Skip For WExist('SigCdPgrR') or WExist('SigCdPgrP')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGCDPGR", 'REC'
		_BarN2 = .T.
	Endif 
	
	If fChecaAcesso('SIGRECAT')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt '\<Antecipa' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGRECAT')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGRECAT"
		_BarN2 = .T.
	Endif
	
	If fChecaAcesso('FCONTAS')
		=MenuDiv_4c_2h911bbft(@Lc_2h911bbft)
	Endif

	If fChecaAcesso('FCONTAS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt '\<Titulos'

		Local lc_2H911BBGA
		lc_2H911BBGA = 'FCONTAS'
		On Bar _ContN2 of ( lc_2H911BBFT ) Activate Popup ( lc_2H911BBGA )
		Define Popup ( lc_2H911BBGA ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If !Used('SigOpOpe')
			= MenuAbrirTabela_4c('SigOpOpe')
			_Abriu = .T.
		Else
			_Abriu = .F.
		Endif

		Select SigOpOpe
		Set Order to dopes
		_Cont = 0
		Scan For .T. 
			If fChecaAcesso('C'+padl( SigOpOpe.ndopes, 8, '0') )
				_ContN3 = _ContN3 + 1
				= MenuChecarSub_4c(@lc_2H911BBGA, @_ContN3)
				_Cont = _Cont + 1
				Define Bar _ContN3 of ( lc_2H911BBGA ) Prompt Proper( dopes ) Skip For wexist('SigPgTit')
				On Selection Bar _ContN3 of ( lc_2H911BBGA ) DO MenuModTit_4c WITH UPPER(PROMPT())
				_BarN3 = .T.
			Endif 
		Endscan
		If _Abriu
			Use In SigOpOpe
		EndIf
	Endif 

	=MenuDiv_4c_2h911bbft(@Lc_2h911bbft)

	If fChecaAcesso('FCOBBAN')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'Cobran' + CHR(231) + 'a \<Banc' + CHR(225) + 'ria'

		Local lc_2H911BBGB
		lc_2H911BBGB = 'FCOBBAN'
		On Bar _ContN2 of ( lc_2H911BBFT ) Activate Popup ( lc_2H911BBGB )
		Define Popup ( lc_2H911BBGB ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SIGPRCNB')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBGB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBGB ) Prompt 'Gera' + CHR(231) + CHR(227) + 'o CNAB' Skip For WExist('SIGPRCNB')
			On Selection Bar _ContN3 of ( lc_2H911BBGB ) DO MenuAbrirTela_4c WITH "SIGPRCNB"
			_BarN3 = .T.
		Endif && fChecaAcesso( 'SIGPRCNB' )
		
		If fChecaAcesso('SIGPGCNB')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBGB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBGB ) Prompt 'Gera' + CHR(231) + CHR(227) + 'o CNAB de pagamento' Skip For WExist('SIGPGCNB')
			On Selection Bar _ContN3 of ( lc_2H911BBGB ) DO MenuAbrirTela_4c WITH "SIGPGCNB"
			_BarN3 = .T.
		Endif && fChecaAcesso( 'SIGPRCNB' )
	Endif && fChecaAcesso('FCOBBAN')

	=MenuDiv_4c_2h911bbft(@Lc_2h911bbft)

	If fChecaAcesso('SIGOPLINC')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt '\<Lotes de Instru' + CHR(231) + CHR(245) + 'es de Cheques'  Skip For WExist('SIGOPLINC') Or WExist('SIGOPLINT')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGOPLIN", 1
		_BarN2 = .T.
	Endif && fChecaAcesso( 'SIGOPLINC' )

	If fChecaAcesso('SIGOPLINT')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'Lotes de Instr\<u' + CHR(231) + CHR(245) + 'es de Titulos'  Skip For WExist('SIGOPLINT') Or WExist('SIGOPLINC')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGOPLIN", 2
		_BarN2 = .T.
	Endif && fChecaAcesso( 'SIGOPLINT' )

	If fChecaAcesso('SigPrCfn')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'C' + CHR(225) + 'lculo de \<Juros'  Skip For WExist('SigPrCfn')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGPRCFN"
		_BarN2 = .T.
	Endif && fChecaAcesso( 'SigPrCfn' )
	
	If fChecaAcesso('SIGCDCCJ')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBFT ) Prompt 'Simula' + CHR(231) + CHR(227) + 'o de C' + CHR(225) + 'lculo de J\<uros'  Skip For WExist('SIGCDCCJ')
		On Selection Bar _ContN2 of ( lc_2H911BBFT ) DO MenuAbrirTela_4c WITH "SIGCDCCJ"
		_BarN2 = .T.
	Endif && fChecaAcesso( 'SIGCDCCJ' )
	
Endif && fChecaAcesso('FINANCEIRO')
EndProc

Procedure Menu_4c_PRODUCAO
Local lc_2H911BBGO
lc_2H911BBGO = 'INDUSTRIA'

If fChecaAcesso('INDUSTRIA')
	Define Pad (lc_2H911BBGO) of _MSysMenu Prompt '\<Ind' + CHR(250) + 'stria'  Key alt+i
	On Pad (lc_2H911BBGO) of _MSysMenu Activate Popup (lc_2H911BBGO)
	Define Popup (lc_2H911BBGO) Margin 
	_ContN2 = 0
	_BarN2  = .F.

	If fChecaAcesso('SigReGlr')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Reserva \<Autom' + CHR(225) + 'tica'  Skip For WExist('SigReGlr')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPRGLO", .T.,.F.,.F.,'SigReGlr'
		_BarN2 = .T.
	Endif

	If fChecaAcesso('SigPdMfa')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Mudan' + CHR(231) + 'a de \<Fase Autom' + CHR(225) + 'tica'  Skip For WExist('SigPdMfa')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPDMFA"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigPrGlo')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Gerar Industrializa' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigPrGlo')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPRGLO"
		_BarN2 = .T.
	Endif 
	
	If MenuChecaIndSer_4c() Or (gc_4c_UsuarioLogado = [4CONTROL])
		If fChecaAcesso('SigIdIsv')
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
			Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Gerar Industrializa' + CHR(231) + CHR(227) + 'o (S)'  Skip For WExist('SigIdIsv')
			On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGIDISV"
			_BarN2 = .T.
		EndIf
		
		If fChecaAcesso('SigPrGloT')
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
			Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Gerar Industrializa' + CHR(231) + CHR(227) + 'o Por Tipo'  Skip For WExist('SigPrGloT')
			On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPRGLO", .F.,.F.,.F.,'SigPrGloT',.T.
			_BarN2 = .T.
		Endif 

		If fChecaAcesso('SigIdIsvT')
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
			Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Gerar Industrializa' + CHR(231) + CHR(227) + 'o (S) por Tipo'  Skip For WExist('SigIdIsvT')
			On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGIDISV", .f.,.f.,.t.
			_BarN2 = .T.
		Endif 
	EndIf 
	If fChecaAcesso('SigReGla')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Gerar Industrializa' + CHR(231) + CHR(227) + 'o Au\<tom' + CHR(225) + 'tica'  Skip For WExist('SigReGla')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPRGLO", .F.,.T.,.F.,'SigReGla'
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigReGli')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Impress' + CHR(227) + 'o de Industrializa' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReGli')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGREGLI"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigIdVfn')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Verifica Finaliza' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigIdVfn')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGIDVFN"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigIdRpr')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO , @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Confer' + CHR(234) + 'ncia e Reserva de Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigIdRpr') Or WExist('FORM_')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGIDRPR"
		_BarN2 = .T.
	Endif 
	
	If fChecaAcesso('SigCdJrn')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Jornada de Trabalho'  Skip For WExist('SigCdJrn')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGCDJRN"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigPrGlo') Or fChecaAcesso('SigPrGloT')
		=MenuDiv_4c_2h911bbgo(@Lc_2h911bbgo)
	Endif 

	_ContN2 = _ContN2 + 1
	= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		_ContN2 = _ContN2 - 1
	If !Used('SigCdOpd')
		= MenuAbrirTabela_4c('SigCdOpd')
		_Abriu = .T.
	Else
		_Abriu = .F.
	Endif


	Select SigCdOpd
	Set Order to Ordes
	_Cont = 0
	Scan For (SigCdOpd.MENUS = 1)                                                                                  
		llSubMenu = .t.	
		llAceEmp = ( Empty(SigCdOpd.EmpLancs) Or SigCdOpd.EmpLancs = go_4c_Sistema.cCodEmpresa )
		llAceOpe = .t.
		If fChecaAcesso('P'+padl( SigCdOpd.ndopps, 8, '0')) And llSubMenu And llAceEmp And llAceOpe
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
			_BarN2 = .T.
				_Cont = _Cont + 1
				Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt Proper( Dopps ) Skip For wexist('SigPdMp6')
				On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuModProd_4c WITH UPPER( PROMPT () )
		Endif 
	Endscan
	If _Abriu
		Use In SigCdOpd
	Endif

	=MenuDiv_4c_2h911bbgo(@Lc_2h911bbgo)

	If fChecaAcesso('SigCdEpd')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Finaliza' + CHR(231) + CHR(227) + 'o Antecipada'  Skip For WExist('SigCdEpd')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGCDEPD"
		_BarN2 = .T.
	Endif 

	=MenuDiv_4c_2h911bbgo(@Lc_2h911bbgo)

	If fChecaAcesso('SigOpDiv','D')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Separa Industrializa' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigOpDiv')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGOPDIV", 'D'
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigOpDiv','R')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Reinicia Industrializa' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigOpDiv')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGOPDIV", 'R'
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigDivCp','D')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Separa Industrializa' + CHR(231) + CHR(227) + 'o por Componente'  Skip For WExist('SigDivCp')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGDIVCP", 'D'
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigPrAop')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Muda Qtde Industrializa' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigPrAop')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPRAOP"
		_BarN2 = .T.
	Endif

	=MenuDiv_4c_2h911bbgo(@Lc_2h911bbgo)

	If fChecaAcesso('SigLcPes')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Lan' + CHR(231) + 'a P\<eso'  Skip For WExist('SigLcPes')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGLCPES"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigLcPesI')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Lan' + CHR(231) + 'a Peso Simples'  Skip For WExist('SigLcPesI')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGLCPES", .t.
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigCdFea')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Balan' + CHR(231) + 'o'  Skip For WExist('SigCdFea')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGCDFEA"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigCdDmo')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Desfazer Produto'  Skip For WExist('SigCdDmo')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGCDDMO"
		_BarN2 = .T.
	Endif 

	=MenuDiv_4c_2h911bbgo(@Lc_2h911bbgo)

	If fChecaAcesso('SigPrGmi')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt 'Industrializa Estoque M' + CHR(237) + 'nimo'  Skip For WExist('SigPrGmi')
		On Selection Bar _ContN2 of ( lc_2H911BBGO ) DO MenuAbrirTela_4c WITH "SIGPRGMI"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SIGCDFAP')
		=MenuDiv_4c_2h911bbgo(@Lc_2h911bbgo)
	Endif

	If fChecaAcesso('SIGCDFAP')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBGO ) Prompt '\<Diferen' + CHR(231) + 'as de Industrializa' + CHR(231) + CHR(227) + 'o'


		Local lc_2H911BBH3
		lc_2H911BBH3 = 'PLFAPE'
		On Bar _ContN2 of ( lc_2H911BBGO ) Activate Popup ( lc_2H911BBH3 )
		Define Popup ( lc_2H911BBH3 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SIGCDFAPF')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH3 ) Prompt 'Lan' + CHR(231) + 'a Diferen' + CHR(231) + 'as'  Skip For WExist('SIGCDFAPF')
			On Selection Bar _ContN3 of ( lc_2H911BBH3 ) DO MenuAbrirTela_4c WITH "SIGCDFAP", [F]
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDFAPP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH3 ) Prompt 'Purifica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGCDFAPP')
			On Selection Bar _ContN3 of ( lc_2H911BBH3 ) DO MenuAbrirTela_4c WITH "SIGCDFAP", [P]
			_BarN3 = .T.
		Endif 
		If fChecaAcesso('SigPrGf1')
			=MenuDiv_4c_2h911bbh3(@Lc_2h911bbh3)
		Endif 

		If fChecaAcesso('SigPrGf1')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH3 ) Prompt '\<Gr' + CHR(225) + 'fico de Diferen' + CHR(231) + 'as'  Skip For WExist('SigPrGf1')
			On Selection Bar _ContN3 of ( lc_2H911BBH3 ) DO MenuAbrirTela_4c WITH "SIGPRGF1"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReIfp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH3 ) Prompt '\<Relat' + CHR(243) + 'rio de Diferen' + CHR(231) + 'as'  Skip For WExist('SigReIfp')
			On Selection Bar _ContN3 of ( lc_2H911BBH3 ) DO MenuAbrirTela_4c WITH "SIGREIFP"
			_BarN3 = .T.
		Endif 
	Endif 

Endif
ENDPROC

Procedure Menu_4c_CADASTRO
Local lc_2H911BBH4
lc_2H911BBH4 = 'CADASTRO'

If fChecaAcesso('CADASTRO')
	Define Pad (lc_2H911BBH4) of _MSysMenu Prompt '\<Cadastros'  Key ALT+C
	On Pad (lc_2H911BBH4) of _MSysMenu Activate Popup (lc_2H911BBH4)
	Define Popup (lc_2H911BBH4) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If fChecaAcesso('EMPRESA')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'E\<mpresas'


		Local lc_2H911BBH5
		lc_2H911BBH5 = 'EMPRESA'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBH5 )
		Define Popup ( lc_2H911BBH5 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		
		If fChecaAcesso('SIGCDEMP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH5 ) Prompt 'E\<mpresa'  Skip For WExist('SIGCDEMP')
			On Selection Bar _ContN3 of ( lc_2H911BBH5 ) DO MenuAbrirTela_4c WITH "SIGCDEMP"
			_BarN3 = .T.
		Endif && fChecaAcesso( 'SIGCDEMP' )
		
		If fChecaAcesso('SigCdGem')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH5 ) Prompt 'Grupo \<Empresarial'  Skip For WExist('SigCdGem')
			On Selection Bar _ContN3 of ( lc_2H911BBH5 ) DO MenuAbrirTela_4c WITH "SIGCDGEM"
			_BarN3 = .T.
		Endif 
		
	Endif && fChecaAcesso( 'EMPRESA' )

	If fChecaAcesso('PLCONTAS')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('PLCONTAS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt '\<Controle de Contas'


		Local lc_2H911BBH6
		lc_2H911BBH6 = 'PLCONTAS'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBH6 )
		Define Popup ( lc_2H911BBH6 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdCta')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Contas'  Skip For WExist('SigCdCta')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDCTA"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCcr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Grupo de Contas'  Skip For WExist('SigCdCcr')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDCCR"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDVEN')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'Presen' + CHR(231) + 'a de Vendedores'  Skip For WExist('SIGCDVEN')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDVEN"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('SigCdTcl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'C\<lasses'  Skip For WExist('SigCdTcl')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDTCL"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdCrc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdCrc')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDCRC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdMpl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'Complementos de Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdMpl')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDMPL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCco')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'C\<lassifica' + CHR(231) + CHR(227) + 'o de Contas'  Skip For WExist('SigCdCco')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDCCO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCes')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'Classificacao de Esto\<que'  Skip For WExist('SigCdCes')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDCES"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso([APONTAMTO])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt [Avalia] + CHR(231) + CHR(227) + [o de Contas] Skip For WExist([SIGCDCAD])
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDCAD", [APONTAMTO], 15
			_BarN3 = .T.
		EndIf 

		If fChecaAcesso('SigCdReg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Regi' + CHR(227) + 'o'  Skip For WExist('SigCdReg')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDREG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdScl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Situa' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdScl')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDSCL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdSeg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'Seg\<mento de Contas'  Skip For WExist('SigCdSeg')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDSEG"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdVca')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'Resp\<ons' + CHR(225) + 'veis das Contas'  Skip For WExist('SigCdVca')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDVCA"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDVIS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Visitas'  Skip For WExist('SIGCDVIS')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDVIS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDENR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Endere' + CHR(231) + 'os com Restri' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGCDVIS')
			On Selection Bar _ContN3 of ( lc_2H911BBH6 ) DO MenuAbrirTela_4c WITH "SIGCDENR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('FTECNICA')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt '\<Perfil'


			Local lc_2H911BBHI
			lc_2H911BBHI = 'FTECNICA'
			On Bar _ContN3 of ( lc_2H911BBH6 ) Activate Popup ( lc_2H911BBHI )
			Define Popup ( lc_2H911BBHI ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigCdCrpC')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHI ) Prompt 'Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdCrp')
				On Selection Bar _ContN4 of ( lc_2H911BBHI ) DO MenuAbrirTela_4c WITH "SIGCDCRP", 'C'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigCdMppC')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHI ) Prompt 'Complemento de Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdMpp')
				On Selection Bar _ContN4 of ( lc_2H911BBHI ) DO MenuAbrirTela_4c WITH "SIGCDMPP", 'C'
				_BarN4 = .T.
			Endif 
		Endif 

		=MenuDiv_4c_2h911bbh6(@Lc_2h911bbh6)

		If fChecaAcesso('CCREDITO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBH6 ) Prompt 'C\<entral de Cr' + CHR(233) + 'dito'


			Local lc_2H911BBHJ
			lc_2H911BBHJ = 'CCREDITO'
			On Bar _ContN3 of ( lc_2H911BBH6 ) Activate Popup ( lc_2H911BBHJ )
			Define Popup ( lc_2H911BBHJ ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigCdOco')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHJ, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHJ ) Prompt '\<Ocorr' + CHR(234) + 'ncias'  Skip For WExist('SigCdOco')
				On Selection Bar _ContN4 of ( lc_2H911BBHJ ) DO MenuAbrirTela_4c WITH "SIGCDOCO"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigPrLnc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHJ, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHJ ) Prompt '\<Lan' + CHR(231) + 'amentos'  Skip For WExist('SigPrLnc')
				On Selection Bar _ContN4 of ( lc_2H911BBHJ ) DO MenuAbrirTela_4c WITH "SIGPRLNC"
				_BarN4 = .T.
			Endif 

		Endif 

	Endif 

	If fChecaAcesso('Pessoal')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('Pessoal')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Pes\<soais'

		Local lc_2H911BBOW
		lc_2H911BBOW = 'PESSOAL'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBOW )
		Define Popup ( lc_2H911BBOW ) Margin Shadow 
		_BarN2  = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdCar')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOW ) Prompt 'C\<argos'  Skip For WExist('SigCdCar')
			On Selection Bar _ContN3 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDCAR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdDpt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOW ) Prompt '\<Departamentos'  Skip For WExist('SigCdDpt')
			On Selection Bar _ContN3 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDDPT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdUsu')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOW ) Prompt '\<Usu' + CHR(225) + 'rios'  Skip For WExist('SigCdUsu')
			On Selection Bar _ContN3 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDUSU"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDACJ')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOW ) Prompt 'Acessos de \<JOB'  Skip For WExist('SIGCDACJ')
			On Selection Bar _ContN3 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDACJ"
			_BarN3 = .T.
		Endif 
	Endif

	If fChecaAcesso('PRODUTOS')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('PRODUTOS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt '\<Produtos'


		Local lc_2H911BBHK
		lc_2H911BBHK = 'PRODUTOS'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBHK )
		Define Popup ( lc_2H911BBHK ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdPro')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Produtos'  Skip For WExist('SigCdPro') Or WExist('SigCdProA')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDPRO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('MNALTPRO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Altera' + CHR(231) + CHR(227) + 'o de Produtos'


			Local lc_2H911BBHL
			lc_2H911BBHL = 'MNALTPRO'
			On Bar _ContN3 of ( lc_2H911BBHK ) Activate Popup ( lc_2H911BBHL )
			Define Popup ( lc_2H911BBHL ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigCdProA')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHL, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHL ) Prompt '\<Altera' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdProA') Or WExist('SigCdPro')
				On Selection Bar _ContN4 of ( lc_2H911BBHL ) DO MenuAbrirTela_4c WITH "SIGCDPRO", .f., .f., .t., 'SigCdProA'
				_BarN4 = .T.
			Endif 
		Endif 

		If fChecaAcesso([MNPROTIPOS])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Tipos'

			Local lc_2H911BBHM
			lc_2H911BBHM = 'MNPROTIPOS'
			On Bar _ContN3 of ( lc_2H911BBHK ) Activate Popup ( lc_2H911BBHM )
			Define Popup ( lc_2H911BBHM ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigCdTpc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHM, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHM ) Prompt '\<Tipos de Composi' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdTpc')
				On Selection Bar _ContN4 of ( lc_2H911BBHM ) DO MenuAbrirTela_4c WITH "SIGCDTPC"
				_BarN4 = .T.
			Endif 
		Endif 

		If fChecaAcesso('MNPRECOS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'P\<recifica' + CHR(231) + CHR(227) + 'o'

			Local lc_2H911BBHN
			lc_2H911BBHN = 'MNPRECOS'
			On Bar _ContN3 of ( lc_2H911BBHK ) Activate Popup ( lc_2H911BBHN )
			Define Popup ( lc_2H911BBHN ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigPrApr')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHN, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHN ) Prompt 'Reajuste de Precifica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigPrApr')
				On Selection Bar _ContN4 of ( lc_2H911BBHN ) DO MenuAbrirTela_4c WITH "SIGPRAPR"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigCdLpr')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHN, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHN ) Prompt 'Listas de Precifica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdLpr')
				On Selection Bar _ContN4 of ( lc_2H911BBHN ) DO MenuAbrirTela_4c WITH "SIGCDLPR"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigPrPre')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHN, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHN ) Prompt 'Produtos com Altera' + CHR(231) + CHR(227) + 'o de Precos'  Skip For WExist('SigPrPre')
				On Selection Bar _ContN4 of ( lc_2H911BBHN ) DO MenuAbrirTela_4c WITH "SIGPRPRE"
				_BarN4 = .T.
			Endif 
		Endif 


		If fChecaAcesso('SigCdGpd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Grupo de Produto'  Skip For wexist('SigCdGpd')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDGPD"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDGPR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'G\<rande Grupo'  Skip For WExist('SIGCDGPR')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDGPR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdUni')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Unidades'  Skip For wexist('SigCdUni')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDUNI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso([MNIDENTI])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Identidade'


			Local lc_2H911BBHY
			lc_2H911BBHY = 'MNIDENTI'
			On Bar _ContN3 of ( lc_2H911BBHK ) Activate Popup ( lc_2H911BBHY )
			Define Popup ( lc_2H911BBHY ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigCdFpr')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHY, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHY ) Prompt 'Modelos de Produtos'  Skip For WExist('SigCdFpr')
				On Selection Bar _ContN4 of ( lc_2H911BBHY ) DO MenuAbrirTela_4c WITH "SIGCDFPR"
				_BarN4 = .T.
			Endif
		Endif 

		If fChecaAcesso('SigCdCrp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdCrp')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCRP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdMpp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Complementos de Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdMpp')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDMPP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso([MNLOCHIER])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Hierarquia'


			Local lc_2H911BBHZ
			lc_2H911BBHZ = 'MNLOCHIER'
			On Bar _ContN3 of ( lc_2H911BBHK ) Activate Popup ( lc_2H911BBHZ )
			Define Popup ( lc_2H911BBHZ ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigLcNv1')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHZ, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHZ ) Prompt 'Base de Localiza' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigLcNv1')
				On Selection Bar _ContN4 of ( lc_2H911BBHZ ) DO MenuAbrirTela_4c WITH "SIGLCNV1"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SigLcNv2')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHZ, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHZ ) Prompt 'Localiza' + CHR(231) + CHR(227) + 'o Segundo N' + CHR(237) + 'vel'  Skip For WExist('SigLcNv2')
				On Selection Bar _ContN4 of ( lc_2H911BBHZ ) DO MenuAbrirTela_4c WITH "SIGLCNV2"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SigLcNv3')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHZ, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHZ ) Prompt 'Localiza' + CHR(231) + CHR(227) + 'o Terceiro N' + CHR(237) + 'vel'  Skip For WExist('SigLcNv3')
				On Selection Bar _ContN4 of ( lc_2H911BBHZ ) DO MenuAbrirTela_4c WITH "SIGLCNV3"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SigLcNv4')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBHZ, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBHZ ) Prompt 'Localiza' + CHR(231) + CHR(227) + 'o Quarto N' + CHR(237) + 'vel'  Skip For WExist('SigLcNv4')
				On Selection Bar _ContN4 of ( lc_2H911BBHZ ) DO MenuAbrirTela_4c WITH "SIGLCNV4"
				_BarN4 = .T.
			Endif 
			
		Endif 
		
		If fChecaAcesso('SigCdCtg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Categorias'  Skip For WExist('SigCdCtg')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCTG"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdCsi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Categorias do Site'  Skip For WExist('SigCdCsi')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCSI"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdDpi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Departamentos do Site'  Skip For WExist('SigCdDpi')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDDPI"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigOpImg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Aquisi' + CHR(231) + CHR(227) + 'o de Imagens'  Skip For WExist('SigOpImg')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGOPIMG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCla')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Classi\<fica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdCla')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCLA"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdPrl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Localiza' + CHR(231) + CHR(227) + 'o'  Skip For wexist('SigCdPrl')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDPRL"
			_BarN3 = .T.
		EndIf
		
		=MenuDiv_4c_2h911bbhk(@Lc_2h911bbhk)

		If fChecaAcesso('SigCdEmb')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Embalagens'  Skip For wexist('SigCdEmb')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDEMB"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCor')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Cores'  Skip For wexist('SigCdCor')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCOR"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdTam')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Tamanhos'  Skip For wexist('SigCdTam')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDTAM"
			_BarN3 = .T.
		Endif

		=MenuDiv_4c_2h911bbhk(@Lc_2h911bbhk)

		If fChecaAcesso('SigCdLin')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'L\<inhas'  Skip For WExist('SigCdLin')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDLIN"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdCol')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Grupo de \<Venda'  Skip For WExist('SigCdCol')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCOL"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdCst')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Co\<nstantes'  Skip For WExist('SigCdCst')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCST"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdFti')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Feitio'  Skip For WExist('SigCdFti')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDFTI"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdMtt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Metal / Teor'  Skip For WExist('SigCdMtt')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDMTT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdTpa')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Tipo de Acabamento'  Skip For WExist('SigCdTpa')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDTPA"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDSER')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Ser\<vi' + CHR(231) + 'os dos Produtos'  Skip For WExist('SIGCDSER')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDSER"
			_BarN3 = .T.
		Endif && FAcesso( 'SIGCDSER' )
		
		=MenuDiv_4c_2h911bbhk(@Lc_2h911bbhk)

		If fChecaAcesso('SigCdTbv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'T\<abela de Varia' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdTbv')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDTBV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDDES')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Cotas de Desconto Por Empresa'  Skip For WExist('SIGCDDES')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDDES"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGCDPMC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Tabela de Promo' + CHR(231) + CHR(245) + 'es por per' + CHR(237) + 'odo'  Skip For WExist('SIGCDPMC')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDPMC"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdClf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Classifica' + CHR(231) + CHR(227) + 'o \<Fiscal'  Skip For WExist('SigCdClf')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCLF"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdOrg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt '\<Origem de Mercadoria'  Skip For WExist('SigCdOrg')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDORG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdEmn')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Estoque \<M' + CHR(237) + 'nimo'  Skip For WExist('SigCdEmn')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDEMN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDRST')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Exclusividade Por Contas'  Skip For WExist('SIGCDRST')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDRST"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso([SIGCDCAD], [TAREFAS])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHK ) Prompt 'Tarefas'  Skip For WExist('SIGCDCAD')
			On Selection Bar _ContN3 of ( lc_2H911BBHK ) DO MenuAbrirTela_4c WITH "SIGCDCAD", [TAREFAS], 10
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso('FATURA')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif

	If fChecaAcesso('FATURA')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Fa\<turamento'


		Local lc_2H911BBID
		lc_2H911BBID = 'FATURA'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBID )
		Define Popup ( lc_2H911BBID ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdUfs')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt '\<UF'  Skip For WExist('SigCdUfs')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDUFS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdMun')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'Munic' + CHR(237) + 'pios'  Skip For WExist('SigCdMun')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDMUN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdPai')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'Pa' + CHR(237) + 'ses'  Skip For WExist('SigCdPai')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDPAI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDCEP') And MenuTemCeps_4c()
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'CEP'  Skip For WExist('SIGCDCEP')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDCEP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdTra')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt '\<Transportadoras'  Skip For WExist('SigCdTra')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDTRA"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdFre')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt '\<Fretes x Cidades'  Skip For WExist('SigCdFre')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDFRE"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdCfo')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'CFOP'  Skip For WExist('SigCdCfo')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDCFO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdSre')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt '\<S' + CHR(233) + 'ries'  Skip For WExist('SigCdSre')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDSRE"
			_BarN3 = .T.
		Endif 
				
		If fChecaAcesso('SigIdIsr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'S' + CHR(233) + 'ries RPS'  Skip For WExist('SigIdIsr')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGIDISR"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdEsp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'Esp' + CHR(233) + 'cies'  Skip For WExist('SigCdEsp')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDESP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdTfi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'T\<ipos'  Skip For WExist('SigCdTfi')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDTFI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdTri')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'T\<ributa' + CHR(231) + CHR(227) + 'o de ICMS'  Skip For WExist('SigCdTri')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDTRI"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdUfd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt '\<ICMS InterEstadual'  Skip For WExist('SigCdUfd')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDUFD"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdIct')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt 'Tipo de Tributa' + CHR(231) + CHR(227) + 'o do ICMS'  Skip For WExist('SigCdIct')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDICT"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdOcc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBID ) Prompt '\<Ocorr' + CHR(234) + 'ncias de Corre' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdOcc')
			On Selection Bar _ContN3 of ( lc_2H911BBID ) DO MenuAbrirTela_4c WITH "SIGCDOCC"
			_BarN3 = .T.
		Endif 

	Endif 
	If fChecaAcesso('CESTOQUE')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif

	If fChecaAcesso('CESTOQUE')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt '\<Estoque'


		Local lc_2H911BBIE
		lc_2H911BBIE = 'CESTOQUE'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBIE )
		Define Popup ( lc_2H911BBIE ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdOpe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt '\<Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdOpe')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDOPE"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdOps')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es Simplificado'  Skip For WExist('SigCdOps')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDOPS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdOpd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es Pendentes'  Skip For WExist('SigCdOpd')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDOPD"
			_BarN3 = .T.
		Endif 
		If fChecaAcesso('SigCdTop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt '\<Tipos de Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdTop')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDTOP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdObs')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'O\<bserva' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdObs')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDOBS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdOcb')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Oco\<rr' + CHR(234) + 'ncias do Balan' + CHR(231) + 'o'  Skip For WExist('SigCdOcb')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDOCB"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdGpe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt '\<Grupo Operacional'  Skip For WExist('SigCdGpe')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDGPE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdSto')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt '\<Status de Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdSto')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDSTO"
			_BarN3 = .T.
		Endif 
		
		*--Rafael - Complementos de Movimentacoes de Estoque
		=MenuDiv_4c_2h911bbh6(@lc_2H911BBIE)

		If fChecaAcesso('SIGCARAPO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Caracter' + CHR(237) + 'sticas de Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdCrp')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDCRP", 'O'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCOMPPO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Complemento de Caracter' + CHR(237) + 'sticas'  Skip For WExist('SIGCDMPP')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDMPP", 'O'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDFCTO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Ficha de Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdFct')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDFCT", 'O'
			_BarN3 = .T.
		Endif 
		
		*--Rafael - Complementos de Movimentacoes de Estoque
		=MenuDiv_4c_2h911bbh6(@lc_2H911BBIE)

		If fChecaAcesso('SigCdCrpO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Caracter' + CHR(237) + 'sticas de Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigCdCrp')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDCRP", 'O'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdMppO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Complemento de Caracter' + CHR(237) + 'sticas'  Skip For WExist('SigCdMpp')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDMPP", 'O'
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigStats')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt '\<Status por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigStats')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGSTATS"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdEvt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIE ) Prompt 'Cadastro de E\<ventos'  Skip For WExist('SigCdEvt')
			On Selection Bar _ContN3 of ( lc_2H911BBIE ) DO MenuAbrirTela_4c WITH "SIGCDEVT"
			_BarN3 = .T.
		Endif 
		
	Endif 

	If fChecaAcesso('CADPRO')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('CADPRO')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Ind' + CHR(250) + 'stria'


		Local lc_2H911BBIT
		lc_2H911BBIT = 'CADPRO'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBIT )
		Define Popup ( lc_2H911BBIT ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdMpd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es de Prod\<u' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdMpd')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDMPD"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdTml')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Tipos de \<Material'  Skip For WExist('SigCdTml')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDTML"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDCNQ')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Con\<quilhas'  Skip For WExist('SIGCDCNQ')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDCNQ"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCat')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt '\<Categorias'  Skip For WExist('SigCdCat')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDCAT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigIdIsc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt '\<Servi' + CHR(231) + 'os'  Skip For WExist('SigIdIsc')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGIDISC"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdMtp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt '\<Metas de Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdMtp')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDMTP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpDmp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt '\<Demonstrativo'  Skip For WExist('SigOpDmp')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGOPDMP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdRss')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt '\<Restri' + CHR(231) + CHR(245) + 'es de Setores'  Skip For WExist('SigCdRss')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDRSS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCrt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Re\<trabalhos'  Skip For WExist('SigCdCrt')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDCRT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCeg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Prioridades de Esto\<que'  Skip For WExist('SigCdCeg')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDCEG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdRop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Restri' + CHR(231) + CHR(245) + 'es por \<Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdRop')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDROP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdNcf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'N' + CHR(227) + 'o-Conformidades'  Skip For WExist('SigCdNcf')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDNCF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdUpd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Unidade Produtiva'  Skip For WExist('SigCdUpd')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDUPD"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdTot')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Tipos de \<Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdTot')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDTOT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigIdIsp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Ser\<vi' + CHR(231) + 'os Polidor'  Skip For WExist('SigIdIsp')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGIDISP"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdTgp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIT ) Prompt 'Tipo de Ordem de \<Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdTgp')
			On Selection Bar _ContN3 of ( lc_2H911BBIT ) DO MenuAbrirTela_4c WITH "SIGCDTGP"
			_BarN3 = .T.
		Endif 

	Endif 

	If fChecaAcesso('CFINAN')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('CFINAN')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt '\<Financeiro'


		Local lc_2H911BBIU
		lc_2H911BBIU = 'CFINAN'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBIU )
		Define Popup ( lc_2H911BBIU ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('SIGCDOPT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es de C\<heques'  Skip For WExist('SIGCDOPT')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDOPT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdMoe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Moedas'  Skip For WExist('SigCdMoe')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDMOE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdAli')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Al' + CHR(237) + 'neas'  Skip For WExist('SigCdAli')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDALI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdPag')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Condi' + CHR(231) + CHR(227) + 'o de \<Pagamento'  Skip For WExist('SigCdPag')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDPAG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdFor')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Forma de Pagamento'  Skip For WExist('SigCdFor')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDFOR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdInf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Inf.Complementar'  Skip For WExist('SigCdInf')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDINF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdFer')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Feria\<dos'  Skip For WExist('SigCdFer')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDFER"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrInt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Instru' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigPrInt')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGPRINT"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbiu(@Lc_2h911bbiu)

		If fChecaAcesso('SIGCDOTI')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Movimenta' + CHR(231) + CHR(245) + 'es de T' + CHR(237) + 'tulos'  Skip For WExist('SIGCDOTI')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDOTI"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGCDCOC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'O\<corr' + CHR(234) + 'ncias de T' + CHR(237) + 'tulos'  Skip For WExist('SIGCDCOC')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDCOC"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDTPD')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Tipos de Documento'  Skip For WExist('SIGCDTPD')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDTPD"
			_BarN3 = .T.
		Endif
		
		=MenuDiv_4c_2h911bbiu(@Lc_2h911bbiu)

		If fChecaAcesso('SigCdDsp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Disponibilidades'  Skip For wexist('SigCdDsp')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDDSP"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdFpg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Pagamentos'  Skip For wexist('SigCdFpg')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDFPG"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdRec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt '\<Recebimentos'  Skip For wexist('SigCdRec')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDREC"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdRcc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Rateio de Centro de Custos'  Skip For WExist('SigCdRcc')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDRCC"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdMtz')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Matriz de Saldos por Centro de Custo'  Skip For WExist('SigCdMtz')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDMTZ"
			_BarN3 = .T.
		Endif
		
		=MenuDiv_4c_2h911bbiu(@Lc_2h911bbiu)

		If fChecaAcesso('SigCdMrc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Demo\<nstrativos'  Skip For WExist('SigCdMrc')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDMRC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdPec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o Empresarial'  Skip For WExist('SigCdPec')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDPEC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdOrc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Or' + CHR(231) + 'amentos'  Skip For WExist('SigCdOrc')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDORC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso([SIGCDCAD], [ADQUIRENTE])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBIU ) Prompt 'Adquirente'  Skip For WExist('SIGCDCAD')
			On Selection Bar _ContN3 of ( lc_2H911BBIU ) DO MenuAbrirTela_4c WITH "SIGCDCAD", [ADQUIRENTE], 10
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso('CIMPFISCAL')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('CIMPFISCAL')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt '\<Impressora Fiscal'


		Local lc_2H911BBJ9
		lc_2H911BBJ9 = 'CIMPFISCAL'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBJ9 )
		Define Popup ( lc_2H911BBJ9 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdBcc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt '\<Bandeiras de Cart' + CHR(227) + 'o'  Skip For WExist('SigCdBcc')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDBCC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigFiTbb')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'Tabela de \<Tributos'  Skip For WExist('SigFiTbb')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGFITBB"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdFnf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'Finalizadoras \<N' + CHR(227) + 'o Fiscal'  Skip For WExist('SigCdFnf')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDFNF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDFNL')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'Tabela de \<Finaliza' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SIGCDFNL')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDFNL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDFTF')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'Finali\<zadoras (Tef)'  Skip For WExist('SIGCDFTF')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDFTF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigFiCnf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'Compro\<vante N' + CHR(227) + 'o Fiscal (Tef)'  Skip For WExist('SigFiCnf')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGFICNF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigFiRlg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'Relat' + CHR(243) + 'rio \<Gerencial'  Skip For WExist('SigFiRlg')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGFIRLG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDFBI')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt '\<Cadastro de Fabrica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGCDFBI')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDFBI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCfi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt 'I\<CMS - Cupom Fiscal'  Skip For WExist('SigCdCfi')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDCFI"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGCDPAF')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJ9, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJ9 ) Prompt '\<Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SIGCDPAF')
			On Selection Bar _ContN3 of ( lc_2H911BBJ9 ) DO MenuAbrirTela_4c WITH "SIGCDPAF"
			_BarN3 = .T.
		Endif 

	Endif

	If fChecaAcesso('RASTREAB')
		=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)
	Endif 

	If fChecaAcesso('RASTREAB')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Rastrea\<bilidade'


		Local lc_2H911BBJA
		lc_2H911BBJA = 'RASTREAB'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBJA )
		Define Popup ( lc_2H911BBJA ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdTan')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJA, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJA ) Prompt '\<Tipo de An' + CHR(225) + 'lise'  Skip For WExist('SigCdTan')
			On Selection Bar _ContN3 of ( lc_2H911BBJA ) DO MenuAbrirTela_4c WITH "SIGCDTAN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdRan')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJA, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJA ) Prompt '\<Registro de An' + CHR(225) + 'lise'  Skip For WExist('SigCdRan')
			On Selection Bar _ContN3 of ( lc_2H911BBJA ) DO MenuAbrirTela_4c WITH "SIGCDRAN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCfMqf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJA, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJA ) Prompt '\<M' + CHR(225) + 'quinas de Fundi' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCfMqf')
			On Selection Bar _ContN3 of ( lc_2H911BBJA ) DO MenuAbrirTela_4c WITH "SIGCFMQF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdArv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJA, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJA ) Prompt 'Tipos de ' + CHR(193) + 'rvores'  Skip For WExist('SigCdArv')
			On Selection Bar _ContN3 of ( lc_2H911BBJA ) DO MenuAbrirTela_4c WITH "SIGCDARV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdFun')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJA, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJA ) Prompt '\<Cadastro de Fundi' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdFun')
			On Selection Bar _ContN3 of ( lc_2H911BBJA ) DO MenuAbrirTela_4c WITH "SIGCDFUN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCaf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJA, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJA ) Prompt 'Cancela de Op da \<Fundi' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdCaf')
			On Selection Bar _ContN3 of ( lc_2H911BBJA ) DO MenuAbrirTela_4c WITH "SIGCDCAF"
			_BarN3 = .T.
		Endif 

	Endif 

	If fChecaAcesso('SigCdPen')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Pe\<nalidade Comiss' + CHR(227) + 'o'  Skip For WExist('SigCdPen')
		On Selection Bar _ContN2 of ( lc_2H911BBH4 ) DO MenuAbrirTela_4c WITH "SIGCDPEN"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('REMUNERA') or fChecaAcesso([SIGCDCOM])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Rem\<unera' + CHR(231) + CHR(227) + 'o'


		Local lc_2H911BBJB
		lc_2H911BBJB = 'REMUNERA'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBJB )
		Define Popup ( lc_2H911BBJB ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SIGCDCOM')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJB ) Prompt 'Comiss' + CHR(227) + 'o'  Skip For WExist('SIGCDCOM')
			On Selection Bar _ContN3 of ( lc_2H911BBJB ) DO MenuAbrirTela_4c WITH "SIGCDCOM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdSet')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJB ) Prompt 'Setores'  Skip For WExist('SigCdSet')
			On Selection Bar _ContN3 of ( lc_2H911BBJB ) DO MenuAbrirTela_4c WITH "SIGCDSET"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDCVI')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJB ) Prompt 'Comiss' + CHR(245) + 'es de Vendedores Individuais'  Skip For WExist('SIGCDCVI')
			On Selection Bar _ContN3 of ( lc_2H911BBJB ) DO MenuAbrirTela_4c WITH "SIGCDCVI"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdCve')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJB ) Prompt 'Comiss' + CHR(245) + 'es de Vendedores por Cargos'  Skip For WExist('SigCdCve')
			On Selection Bar _ContN3 of ( lc_2H911BBJB ) DO MenuAbrirTela_4c WITH "SIGCDCVE"
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso('SigCdDic')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Dicionario'  Skip For WExist('SigCdDic')
		On Selection Bar _ContN2 of ( lc_2H911BBH4 ) DO MenuAbrirTela_4c WITH "SIGCDDIC"
		_BarN2 = .T.
	Endif && fChecaAcesso( 'SigCdDic' )

	=MenuDiv_4c_2h911bbh4(@Lc_2h911bbh4)

	If fChecaAcesso('SIGCADCB')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Confi\<gura' + CHR(231) + CHR(227) + 'o de Cadastros'  Skip For WExist('SIGCADCB')
		On Selection Bar _ContN2 of ( lc_2H911BBH4 ) DO MenuAbrirTela_4c WITH "SIGCADCB"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SERVI' + CHR(199) + 'OS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt 'Servi' + CHR(231) + 'os'


		Local lc_2H911BBHS
		lc_2H911BBHS = 'SERVI' + CHR(199) + 'OS'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBHS )
		Define Popup ( lc_2H911BBHS ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('SigCdSrv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHS, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHS ) Prompt 'Sa' + CHR(237) + 'da'  Skip For WExist('SigCdSrv')
			On Selection Bar _ContN3 of ( lc_2H911BBHS ) DO MenuAbrirTela_4c WITH "SIGCDSRV", [S]
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdSrvE')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBHS, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBHS ) Prompt 'Entrada'  Skip For WExist('SigCdSrv')
			On Selection Bar _ContN3 of ( lc_2H911BBHS ) DO MenuAbrirTela_4c WITH "SIGCDSRV", [E]
			_BarN3 = .T.
		Endif 
	ENDIF 

	_ContN2 = _ContN2 + 1
	= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		_ContN2 = _ContN2 - 1
	If !Used('SigSyCcb')
		= MenuAbrirTabela_4c('SigSyCcb')
		_Abriu = .T.
	Else
		_Abriu = .F.
	Endif


	Select SigSyCcb
	Set Order to TITS
	_Cont = 0
	Scan For .T.
		llSubMenu = .t.	
		llAceEmp = ( Empty(SigSyCcb.EmpLancs) Or SigSyCcb.EmpLancs = go_4c_Sistema.cCodEmpresa )
		llAceOpe = .t.
		If fChecaAcesso(Alltrim(Upper(SigSyCcb.Tits))) And llSubMenu And llAceEmp And llAceOpe
			_ContN2 = _ContN2 + 1
			= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
			_BarN2 = .T.
				_Cont = _Cont + 1
				Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt Proper( TITS ) Skip For WExist('FORM_') Or WExist('SigCdDrs')
				On Selection Bar _ContN2 of ( lc_2H911BBH4 ) DO MenuModCad_4c WITH UPPER(PROMPT())
		Endif 
	Endscan
	If _Abriu
		Use In SigSyCcb
	Endif

	If fChecaAcesso('LOCAIS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBH4 ) Prompt '\<Locais'

		Local lc_2H911BBNN
		lc_2H911BBNN = 'LOCAIS'
		On Bar _ContN2 of ( lc_2H911BBH4 ) Activate Popup ( lc_2H911BBNN )
		Define Popup ( lc_2H911BBNN ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdLoc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBNN, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBNN ) Prompt '\<Cadastro de Locais'  Skip For WExist('SigCdLoc')
			On Selection Bar _ContN3 of ( lc_2H911BBNN ) DO MenuAbrirTela_4c WITH "SIGCDLOC"
			_BarN3 = .T.
		EndIf
		
		If fChecaAcesso('SIGCDPRC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBNN, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBNN ) Prompt '\<Cadastro de Processos'  Skip For WExist('SIGCDPRC')
			On Selection Bar _ContN3 of ( lc_2H911BBNN ) DO MenuAbrirTela_4c WITH "SIGCDPRC"
			_BarN3 = .T.
		Endif 
	Endif 
Endif 
EndProc

Procedure Menu_4c_CONSULTA
Local lc_2H911BBJP
lc_2H911BBJP = 'PESQUISAS'

If fChecaAcesso('PESQUISA')
	Define Pad (lc_2H911BBJP) of _MSysMenu Prompt '\<Pesquisas'  Key alt+p
	On Pad (lc_2H911BBJP) of _MSysMenu Activate Popup (lc_2H911BBJP)
	Define Popup (lc_2H911BBJP) Margin 
	_ContN2 = 0
	_BarN2  = .F.

	If fChecaAcesso('COESTOQUE')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBJP, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBJP ) Prompt 'Operacional'


		Local lc_2H911BBJR
		lc_2H911BBJR = 'COESTOQUE'
		On Bar _ContN2 of ( lc_2H911BBJP ) Activate Popup ( lc_2H911BBJR )
		Define Popup ( lc_2H911BBJR ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		
		If fChecaAcesso('SigOpCgp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global de \<Produtos'  Skip For wexist('SigOpCgp')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPCGP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpCgv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global de \<Vendas'  Skip For wexist('SigOpCgv')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPCGV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGOPCGC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global de C\<ompras'  Skip For wexist('SIGOPCGC')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPCGC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGOPCGB')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global de C' + CHR(243) + 'digo de \<Barras'  Skip For WExist('SIGOPCGB')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPCGB"
			_BarN3 = .T.
		Endif 
	
		If fChecaAcesso('SIGOPCGF')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global Financeira'  Skip For WExist('SIGOPCGF')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPCGF"
			_BarN3 = .T.
		Endif 
	
		If fChecaAcesso('SigOpHis')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt '\<Hist' + CHR(243) + 'rico de Produtos'  Skip For wexist('SigOpHis')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPHIS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrChr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global de Cheques'  Skip For WExist('SigPrChr')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGPRCHR"
			_BarN3 = .T.		
		Endif 

		If fChecaAcesso('SigPrEs1')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Po\<si' + CHR(231) + CHR(227) + 'o de Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigPrEs1')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGPRES1"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpCcl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es por \<Conta'  Skip For wexist('SigOpCcl')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPCCL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrPpc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Produ\<tos por Conta'  Skip For wexist('SigPrPpc')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGPRPPC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigMvMvt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Acompanhamento Operacional'  Skip For WExist('SigMvMvt')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGMVMVT"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReCsp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Pesquisa Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigReCsp')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGRECSP"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('SigCnSal')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Consulta Hist' + CHR(243) + 'rico de Clintes MC'  Skip For WExist('SigCnSal')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGCNSAL"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigOpVdi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Pesquisa Detalhada'  Skip For WExist('SigOpVdi')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPVDI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpVdr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Atendimento E-Commerce'  Skip For WExist('SigOpVdr')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPVDR"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigOpPck')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Atendimento Picking'  Skip For WExist('SigOpPck')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGOPPCK"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCnTit')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Global de T' + CHR(237) + 'tulos'  Skip For WExist('SigCnTit')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGCNTIT"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdRom')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Romaneios XML'  Skip For WExist('SigCdRom')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGCDROM", ' '
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdRomR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Romaneios Recebimeno XML'  Skip For WExist('SigCdRomR')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGCDROM", 'REC'
			_BarN3 = .T.
		Endif 
				
		If fChecaAcesso('SigPrCtr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBJR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBJR ) Prompt 'Controle de Movimenta' + CHR(231) + CHR(245) + 'es por XML'  Skip For WExist('SigPrCtr')
			On Selection Bar _ContN3 of ( lc_2H911BBJR ) DO MenuAbrirTela_4c WITH "SIGPRCTR"
			_BarN3 = .T.
		Endif 
		
	Endif 

	If fChecaAcesso('COPROD')
		=MenuDiv_4c_2h911bbjp(@Lc_2h911bbjp)
	Endif

	If fChecaAcesso('COPROD')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBJP, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBJP ) Prompt '\<Industrial'


		Local lc_2H911BBK6
		lc_2H911BBK6 = 'COPROD'
		On Bar _ContN2 of ( lc_2H911BBJP ) Activate Popup ( lc_2H911BBK6 )
		Define Popup ( lc_2H911BBK6 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('SigPdMpf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt '\<Consulta Movimenta' + CHR(231) + CHR(227) + 'o Por Funcion' + CHR(225) + 'rio'  Skip For WExist('SigPdMpf')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGPDMPF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCoPcp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt '\<Consulta Controle de Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCoPcp')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGCOPCP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGOPCFE')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt 'Consulta de \<Saldo'  Skip For WExist('SIGOPCFE')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGOPCFE"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbk6(@Lc_2h911bbk6)

		If fChecaAcesso('SigOpCfa')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt 'Analise de \<Falhas'  Skip For WExist('SigOpCfa')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGOPCFA"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrFem')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt '\<Consulta Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigPrFem')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGPRFEM"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbk6(@Lc_2h911bbk6)

		If fChecaAcesso('SigReEsp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt 'Estat' + CHR(237) + 'sticas de Pedidos'  Skip For WExist('SigReEsp')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGREESP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPdAco')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt 'Acompan\<hamentos dos Componentes'  Skip For WExist('SigPdAco')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGPDACO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpCgr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt '\<Rastreamento Industrial'  Skip For WExist('SigOpCgr')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGOPCGR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdPcp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt 'PCP'  Skip For WExist('SigCdPcp')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGCDPCP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpNop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBK6 ) Prompt 'An' + CHR(225) + 'lise OP/Envelopes'  Skip For WExist('SigOpNop')
			On Selection Bar _ContN3 of ( lc_2H911BBK6 ) DO MenuAbrirTela_4c WITH "SIGOPNOP"
			_BarN3 = .T.
		Endif

	Endif 
Endif
EndProc
Procedure Menu_4c_RELATORIOS

Local lc_2H911BBKK
lc_2H911BBKK = 'RELATORIOS'

If fChecaAcesso('RELATORIOS')
	Define Pad (lc_2H911BBKK) of _MSysMenu Prompt '\<Relat' + CHR(243) + 'rios'  Key alt+R
	On Pad (lc_2H911BBKK) of _MSysMenu Activate Popup (lc_2H911BBKK)
	Define Popup (lc_2H911BBKK) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If fChecaAcesso('RCONTAS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Contas'


		Local lc_2H911BBKL
		lc_2H911BBKL = 'RCONTAS'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBKL )
		Define Popup ( lc_2H911BBKL ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigReAni')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKL, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKL ) Prompt 'Ani\<versariantes'  Skip For wexist('SigReAni')
			On Selection Bar _ContN3 of ( lc_2H911BBKL ) DO MenuAbrirTela_4c WITH "SIGREANI"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePlc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKL, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKL ) Prompt 'P\<lano de Contas'  Skip For WExist('SigRePlc')
			On Selection Bar _ContN3 of ( lc_2H911BBKL ) DO MenuAbrirTela_4c WITH "SIGREPLC"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReIdc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKL, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKL ) Prompt '\<Identifica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReIdc')
			On Selection Bar _ContN3 of ( lc_2H911BBKL ) DO MenuAbrirTela_4c WITH "SIGREIDC"
			_BarN3 = .T.
		Endif 
				
		If fChecaAcesso('SIGREVIS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKL, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKL ) Prompt 'Relat' + CHR(243) + 'rio de \<Visitas'  Skip For wexist('SIGREVIS')
			On Selection Bar _ContN3 of ( lc_2H911BBKL ) DO MenuAbrirTela_4c WITH "SIGREVIS"
			_BarN3 = .T.
		Endif
	Endif 

	If fChecaAcesso('RCONTAS')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif

	If fChecaAcesso('RESTOQUE')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Estoque'


		Local lc_2H911BBKM
		lc_2H911BBKM = 'RESTOQUE'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBKM )
		Define Popup ( lc_2H911BBKM ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigReEqe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o de Eti\<quetas por Empresa'  Skip For WExist('SigReEqe')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREEQE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('sigreegg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o de Estoque por Grande Grupo'  Skip For WExist('sigreegg')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREEGG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREPES')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt '\<Posi' + CHR(231) + CHR(227) + 'o de Estoque'  Skip For wexist('SIGREPES')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREPES"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReQtm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt '\<Estoque Alvo'  Skip For wexist('SigReQtm')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREQTM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReEgp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'por G\<rupo de Produto'  Skip For wexist('SigReEgp')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREEGP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReEun')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'por \<Unidade'  Skip For WExist('SigReEun')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREEUN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReHpr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt '\<Hist' + CHR(243) + 'rico do Produto'  Skip For wexist('SigReHpr')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREHPR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReHcp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Hist' + CHR(243) + 'rico de Custo de Produtos'  Skip For WExist('SigReHcp')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREHCP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReHbr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'C' + CHR(243) + 'digo de \<Barras por Estoque'  Skip For WExist('SigReHbr')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREHBR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePsM')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'por Ma\<t' + CHR(233) + 'ria Prima'  Skip For WExist('SigRePsM')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREPSM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReInv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Invent' + CHR(225) + 'rio'  Skip For WExist('SigReInv')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREINV"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePmv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt '\<Vendas de Produtos / Curva ABC'  Skip For WExist('SigRePmv')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREPMV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReCmc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Clientes que Mais Compram'  Skip For WExist('SigReCmc')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGRECMC"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReMef')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Movimenta' + CHR(231) + CHR(227) + 'o por \<Fornecedor'  Skip For WExist('SigReMef')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREMEF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReEqr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Estoque \<Retroativo'  Skip For WExist('SigReEqr')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREEQR"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReMgr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'M\<ovimenta' + CHR(231) + CHR(227) + 'o por Grupo'  Skip For WExist('SigReMgr')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREMGR"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReObs')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt '\<Observa' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigReObs')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREOBS"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReEtl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Estoque por \<Localiza' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReEtl')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREETL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReTfr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt '\<Total por Fornecedor'  Skip For WExist('SigReTfr')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGRETFR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReAeg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'An' + CHR(225) + 'lise de Estoque por \<Grande Grupo'  Skip For WExist('SigReAeg')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREAEG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReAgv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Acompanhamento Por Grupo de Vendas'  Skip For WExist('SigReAgv')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREAGV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReEvv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Estoque Por Valor de Venda'  Skip For WExist('SigReEvv')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREEVV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePgg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Produtos por Grande Grupo'  Skip For WExist('SigRePgg')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREPGG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReApr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt 'Altera' + CHR(231) + CHR(245) + 'es de Produtos'  Skip For WExist('SigReApr')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREAPR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGRECPE')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt  'Diverg' + CHR(234) + 'ncia entre estoques'  Skip For wexist('SIGRECPE')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGRECPE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREVPC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt  'Venda de Produtos por Cliente'  Skip For wexist('SIGREVPC')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGREVPC"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGRECNT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKM, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKM ) Prompt  'Contagem de Estoque por Localiza' + CHR(231) + CHR(227) + 'o'  Skip For wexist('SIGRECNT')
			On Selection Bar _ContN3 of ( lc_2H911BBKM ) DO MenuAbrirTela_4c WITH "SIGRECNT"
			_BarN3 = .T.
		Endif 
		
	Endif 

	If fChecaAcesso('RESTOQUE')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif 

	If fChecaAcesso('ROPEST')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Movimenta' + CHR(231) + CHR(245) + 'es de Estoque'


		Local lc_2H911BBKZ
		lc_2H911BBKZ = 'ROPEST'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBKZ )
		Define Popup ( lc_2H911BBKZ ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('SigReQps')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Quantidade de Produtos - \<Sint' + CHR(233) + 'tico'  Skip For wexist('SigReQps')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREQPS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReQpr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Quantidade de Produtos - \<Resumo'  Skip For wexist('SigReQpr')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREQPR"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbkz(@Lc_2h911bbkz)

		If fChecaAcesso('SigRePro')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Resumo \<de Produtos por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigRePro')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREPRO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReRsp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Resumo de Produtos por Respons' + CHR(225) + 've\<l'  Skip For WExist('SigReRsp')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGRERSP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReMpf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es por \<Vendedor'  Skip For WExist('SigReMpf')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREMPF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReRop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Resumo por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReRop')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREROP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReRof')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Resumo de Movimenta' + CHR(231) + CHR(227) + 'o Por Produtos'  Skip For WExist('SigReRof')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREROF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReOrp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Resumo de Movimenta' + CHR(231) + CHR(245) + 'es por Respons' + CHR(225) + 'vel'  Skip For WExist('SigReOrp')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREORP"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbkz(@Lc_2h911bbkz)

		If fChecaAcesso('SigReVto')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Total por \<Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For wexist('SigReVto')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREVTO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReVtv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Total por \<Vendedor'  Skip For wexist('SigReVtv')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREVTV"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbkz(@Lc_2h911bbkz)

		If fChecaAcesso('SigReOex')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Movimenta' + CHR(231) + CHR(245) + 'es \<Exclu' + CHR(237) + 'das'  Skip For wexist('SigReOex')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREOEX"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbkz(@Lc_2h911bbkz)

		If fChecaAcesso('SigReFcx')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Fec\<hamento 40x80'  Skip For WExist('SigReFcx')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREFCX"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReFec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Fec\<hamento de Caixa'  Skip For WExist('SigReFec')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREFEC"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('SigReFc1')		&& mena - 19/05/2017
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Fechamento da Venda Diaria'  Skip For WExist('SigReFc1')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREFC1"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReFcD')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Informativo da Venda Diaria'  Skip For WExist('SigReFcD')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREFCD"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReNfp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Nota Fiscal Eletr' + CHR(244) + 'nica'  Skip For WExist('SigReNfp')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGRENFP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReOpe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Por M\<ovimenta' + CHR(231) + CHR(227) + 'o'  Skip For wexist('SigReOpe')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREOPE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReUto')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Utiliza' + CHR(231) + CHR(227) + 'o de Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigReUto')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREUTO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReAnr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'De Res\<ultados'  Skip For wexist('SigReAnr')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREANR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReOps')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Por Movimenta' + CHR(231) + CHR(227) + 'o S\<int' + CHR(233) + 'tico'  Skip For WExist('SigReOps')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREOPS"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePpm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Produ\<tos em Promo' + CHR(231) + CHR(227) + 'o'  Skip For wexist('SigRePpm')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREPPM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReDoc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Impress' + CHR(227) + 'o de Documentos'  Skip For WExist('SigReDoc')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREDOC"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbkz(@Lc_2h911bbkz)

		If fChecaAcesso('SigReAds')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Apura' + CHR(231) + CHR(227) + 'o de Desconto'  Skip For WExist('SigReAds')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREADS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReMvE')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Movimenta' + CHR(231) + CHR(227) + 'o de Estoque'  Skip For WExist('SigReMvE')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREMVE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReAto')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'An' + CHR(225) + 'lise de Estoque por Tipo de Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReAto')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREATO"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReMCp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBKZ ) Prompt 'Totalizador de Composi' + CHR(231) + CHR(227) + 'o por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReMCp')
			On Selection Bar _ContN3 of ( lc_2H911BBKZ ) DO MenuAbrirTela_4c WITH "SIGREMCP"
			_BarN3 = .T.
		Endif 
		
	Endif

	If fChecaAcesso('ROPEST')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif 

	If fChecaAcesso('RFINAN')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Financeiro'


		Local lc_2H911BBLF
		lc_2H911BBLF = 'RFINAN'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBLF )
		Define Popup ( lc_2H911BBLF ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso([RCCORRENTE])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt '\<Contas Correntes'


			Local lc_2H911BBLG
			lc_2H911BBLG = 'RCCORRENTE'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLG )
			Define Popup ( lc_2H911BBLG ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigReMvf')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'Movimenta' + CHR(231) + CHR(227) + 'o \<Financeira'  Skip For WExist('SigReMvf')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGREMVF"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReMvc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'M\<ovimenta' + CHR(231) + CHR(227) + 'o de Conta'  Skip For WExist('SigReMvc')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGREMVC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReMcd')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'Movimenta' + CHR(231) + CHR(227) + 'o de Conta Di' + CHR(225) + 'ria'  Skip For WExist('SigReMcd')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGREMCD"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePsc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o de Conta'  Skip For WExist('SigRePsc')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGREPSC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePnc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o de Conta N' + CHR(227) + 'o Conciliada'  Skip For WExist('SigRePnc')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGREPNC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReCnd')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o de Lan' + CHR(231) + 'amentos N' + CHR(227) + 'o Conciliados'  Skip For WExist('SigReCnd')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGRECND"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReCrP')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt '\<Cr' + CHR(233) + 'ditos/D' + CHR(233) + 'bitos Pendentes'  Skip For WExist('SigReCrP')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGRECRP"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReCad')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLG, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLG ) Prompt 'Relat' + CHR(243) + 'rio de Contas A\<uditadas'  Skip For WExist('SigReCad')
				On Selection Bar _ContN4 of ( lc_2H911BBLG ) DO MenuAbrirTela_4c WITH "SIGRECAD"
				_BarN4 = .T.
			Endif 
		Endif 

		If fChecaAcesso([RTITULOS])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt '\<Titulos'


			Local lc_2H911BBLH
			lc_2H911BBLH = 'RTITULOS'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLH )
			Define Popup ( lc_2H911BBLH ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigReTvc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLH, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLH ) Prompt 'T' + CHR(237) + 'tulos por Vencimento'  Skip For WExist('SigReTvc')
				On Selection Bar _ContN4 of ( lc_2H911BBLH ) DO MenuAbrirTela_4c WITH "SIGRETVC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReTrs','CONTABIL')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLH, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLH ) Prompt 'T' + CHR(237) + 'tulos por Respons' + CHR(225) + 'vel'  Skip For WExist('SigReTrs')
				On Selection Bar _ContN4 of ( lc_2H911BBLH ) DO MenuAbrirTela_4c WITH "SIGRETRS"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReToc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLH, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLH ) Prompt 'Titulos Por Ocorr' + CHR(234) + 'ncias'  Skip For WExist('SigReToc')
				On Selection Bar _ContN4 of ( lc_2H911BBLH ) DO MenuAbrirTela_4c WITH "SIGRETOC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePot')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLH, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLH ) Prompt 'Pend' + CHR(234) + 'ncias por Movimenta' + CHR(231) + CHR(227) + 'o de T' + CHR(237) + 'tulo'  Skip For WExist('SigRePot')
				On Selection Bar _ContN4 of ( lc_2H911BBLH ) DO MenuAbrirTela_4c WITH "SIGREPOT"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReApp')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLH, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLH ) Prompt 'Relat' + CHR(243) + 'rio de An' + CHR(225) + 'lise ' + CHR(224) + ' Pagar/Receber'  Skip For WExist('SigReApp')
				On Selection Bar _ContN4 of ( lc_2H911BBLH ) DO MenuAbrirTela_4c WITH "SIGREAPP"
				_BarN4 = .T.
			Endif 

		Endif 

		If fChecaAcesso([RCONTABIL])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt 'Conta\<bilidade'


			Local lc_2H911BBLI
			lc_2H911BBLI = 'RCONTABIL'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLI )
			Define Popup ( lc_2H911BBLI ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SIGREDTVM')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt '\<Mapa de Contas'  Skip For WExist('SIGREDTVM')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREDTV", 2
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SIGREDTVP')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt '\<Demonstrativos'  Skip For WExist('SIGREDTVP')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREDTV"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReLpf')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Lucratividade por \<Fornecedor'  Skip For WExist('SigReLpf')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGRELPF"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SIGREPPT')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Pos\<i' + CHR(231) + CHR(227) + 'o Patrimonial'  Skip For WExist('SIGREPPT')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREPPT"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReBal')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Ba\<lan' + CHR(231) + 'o'  Skip For wexist('SigReBal')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREBAL"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SIGREFFI')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Fluxo \<Anal' + CHR(237) + 'tico'  Skip For wexist('SigReFfi')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREFFI"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SIGREFFN')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Fluxo \<Sint' + CHR(233) + 'tico'  Skip For wexist('SIGREFFN')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREFFN"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigReRtb')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt '\<Rentabilidade'  Skip For WExist('SigReRtb')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGRERTB"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReBct')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Balance\<te'  Skip For WExist('SigReBct')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREBCT"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReBnc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Contas n' + CHR(227) + 'o Contabili\<zadas'  Skip For WExist('SigReBnc')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREBNC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReDir')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Comprovante Anual de Reten' + CHR(231) + CHR(227) + 'o de Impostos'  Skip For WExist('SigReDir')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREDIR"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SigReCmv')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'C' + CHR(225) + 'lculo do CMV'  Skip For WExist('SigReCmv')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGRECMV"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePec')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLI, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLI ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o Empresarial'  Skip For WExist('SigRePec')
				On Selection Bar _ContN4 of ( lc_2H911BBLI ) DO MenuAbrirTela_4c WITH "SIGREPEC"
				_BarN4 = .T.
			Endif 

		Endif

		If fChecaAcesso([RCAIXA])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt 'Cai\<xa'


			Local lc_2H911BBLU
			lc_2H911BBLU = 'RCAIXA'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLU )
			Define Popup ( lc_2H911BBLU ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigRePpo')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLU, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLU ) Prompt 'Parcelas Por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigRePpo')
				On Selection Bar _ContN4 of ( lc_2H911BBLU ) DO MenuAbrirTela_4c WITH "SIGREPPO"
				_BarN4 = .T.
			Endif 
		Endif 

		If fChecaAcesso([RCARTAOCRE])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt '\<Cart' + CHR(227) + 'o de Cr' + CHR(233) + 'dito'


			Local lc_2H911BBLV
			lc_2H911BBLV = 'RCARTAOCRE'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLV )
			Define Popup ( lc_2H911BBLV ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigReCtc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLV ) Prompt 'C\<art' + CHR(227) + 'o de Cr' + CHR(233) + 'dito'  Skip For wexist('SigReCtc')
				On Selection Bar _ContN4 of ( lc_2H911BBLV ) DO MenuAbrirTela_4c WITH "SIGRECTC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReSct')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLV ) Prompt 'Situa' + CHR(231) + CHR(227) + 'o de Cart' + CHR(245) + 'es de Cr' + CHR(233) + 'dito'  Skip For WExist('SigReSct')
				On Selection Bar _ContN4 of ( lc_2H911BBLV ) DO MenuAbrirTela_4c WITH "SIGRESCT"
				_BarN4 = .T.
			Endif 

		Endif

		If fChecaAcesso("RFRECEBER")
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt '\<Recebimentos'


			Local lc_2H911BBLW
			lc_2H911BBLW = 'RFRECEBER'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLW )
			Define Popup ( lc_2H911BBLW ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigReVrc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt '\<Varia' + CHR(231) + CHR(227) + 'o de Recebimento'  Skip For WExist('SigReVrc')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGREVRC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePrp', 'RECEBER')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt '\<Parcelas ' + CHR(224) + ' Receber'  Skip For wexist('SigRePrp')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGREPRP", 'RECEBER'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePrv')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt 'Parcelas a Receber por Vendedor'  Skip For WExist('SigRePrv')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGREPRV", 'RECEBER'
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigRePrc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt '\<Parcelas ' + CHR(224) + ' Receber por Ag. Cobrador'  Skip For WExist('SigRePrc')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGREPRC", 'RECEBER'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePgr','RECEBE')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt 'Recebimentos'  Skip For WExist('SigRePgr')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGREPGR", 'R'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReRpv')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt 'Recebimentos por \<Vendedor'  Skip For WExist('SigReRpv')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGRERPV"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReRpf')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLW, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLW ) Prompt 'Forma de Recebimento'  Skip For WExist('SigReRpf')
				On Selection Bar _ContN4 of ( lc_2H911BBLW ) DO MenuAbrirTela_4c WITH "SIGRERPF"
				_BarN4 = .T.
			Endif 

		Endif 

		If fChecaAcesso('RFPAGAR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt '\<Pagamentos'


			Local lc_2H911BBLX
			lc_2H911BBLX = 'RFPAGAR'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBLX )
			Define Popup ( lc_2H911BBLX ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigRePrpP', 'PAGAR')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt '\<Parcelas ' + CHR(224) + ' Pagar'  Skip For WExist('SigRePrp')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPRP", 'PAGAR','SigRePrpP'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePrvP')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Parcelas a Pagar por \<Vendedor'  Skip For WExist('SigRePrvP')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPRV", 'PAGAR','SigRePrvP'
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigRePrcP')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Parcelas ' + CHR(224) + ' Pagar por \<Ag. Cobrador'  Skip For WExist('SigRePrcP')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPRC", 'PAGAR','SigRePrcP'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePgrP' ,'PAGA')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Paga\<mentos'  Skip For WExist('SigRePgrP')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPGR", 'P','SigRePgrP'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePuc' ,'PAGA')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Pagamentos por \<Centro de Custo'  Skip For WExist('SigRePuc')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPUC", 'P'
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePucF' , 'PAGA')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Pagamentos por Fornecedor'  Skip For WExist('SigRePuc')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPUC", 'P', .F., .T.
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigRePuc' , 'PAGA_CTB')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Pagamentos por Fornecedor <P>'  Skip For WExist('SigRePuc')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPUC", 'P', 'CONTABIL', .T.
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigRePfc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBLX, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBLX ) Prompt 'Pagamento Por Fornecedor / CC'  Skip For WExist('SigRePfc')
				On Selection Bar _ContN4 of ( lc_2H911BBLX ) DO MenuAbrirTela_4c WITH "SIGREPFC", 'P', .F., .T.
				_BarN4 = .T.
			Endif

		Endif 

		If fChecaAcesso('RFCHEQUES')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBLF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBLF ) Prompt '\<Cheques'


			Local lc_2H911BBMA
			lc_2H911BBMA = 'RFCHEQUES'
			On Bar _ContN3 of ( lc_2H911BBLF ) Activate Popup ( lc_2H911BBMA )
			Define Popup ( lc_2H911BBMA ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigReChe')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt '\<Movimenta' + CHR(231) + CHR(227) + 'o de Cheques'  Skip For WExist('SigReChe')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGRECHE"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigReChp')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt 'Cheques \<Pendentes'  Skip For WExist('SigReChp')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGRECHP"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReCbh')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt 'Che\<ques Em Aberto'  Skip For WExist('SigReCbh')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGRECBH"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigReCpr')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt '\<Cheques Prorrogados'  Skip For WExist('SigReCpr')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGRECPR"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReCca')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o de Cheques por Carteira'  Skip For WExist('SigReCca')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGRECCA"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SigReHpe')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt '\<Resumo de Cheques Pendentes'  Skip For WExist('SigReHpe')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGREHPE"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigReCrt')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt 'Cheques por Carteira'  Skip For WExist('SigReCrt')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGRECRT"
				_BarN4 = .T.
			Endif

			=MenuDiv_4c_2h911bbma(@Lc_2h911bbma)

			If fChecaAcesso('SigReHtc')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt 'Cheques \<Emitidos'  Skip For WExist('SigReHtc')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGREHTC"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigCdChm')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBMA ) Prompt 'E\<miss' + CHR(227) + 'o de Cheques'  Skip For WExist('SigCdChm')
				On Selection Bar _ContN4 of ( lc_2H911BBMA ) DO MenuAbrirTela_4c WITH "SIGCDCHM"
				_BarN4 = .T.
			Endif 

		Endif 

	Endif 

	If fChecaAcesso('RFINAN')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif 

	If fChecaAcesso('RCOMIS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt 'Co\<miss' + CHR(227) + 'o'

		Local lc_2H911BBMB
		lc_2H911BBMB = 'RCOMIS'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBMB )
		Define Popup ( lc_2H911BBMB ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigReCom')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt '\<Comiss' + CHR(227) + 'o'  Skip For WExist('SigReCom')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGRECOM"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReCmm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Mapa de Comiss' + CHR(227) + 'o Por Vendedor'  Skip For WExist('SigReCmm')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGRECMM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePvm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Posi' + CHR(231) + CHR(227) + 'o Mensal de Vendedores'  Skip For WExist('SigRePvm')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGREPVM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReMet')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Metas por Vendedor'  Skip For WExist('SigReMet')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGREMET"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReCor')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Pendente por Vendedor'  Skip For WExist('SigReCor')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGRECOR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReCop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Comiss' + CHR(227) + 'o por Recebimento'  Skip For WExist('SigReCop')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGRECOP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReCog') And MenuEmpComiss_4c() = 2
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Por \<Grupo de Produto'  Skip For WExist('SigReCog')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGRECOG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReCsm') And MenuEmpComiss_4c() # 2
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Por Condi' + CHR(231) + CHR(227) + 'o de \<Pagamento'  Skip For WExist('SigReCsm')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGRECSM"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReDes')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Cotas de Desconto por Empresa'  Skip For WExist('SigReDes')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGREDES"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReMLV')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMB, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMB ) Prompt 'Metas por Loja/Vendedores'  Skip For WExist('SigReMLV')
			On Selection Bar _ContN3 of ( lc_2H911BBMB ) DO MenuAbrirTela_4c WITH "SIGREMLV"
			_BarN3 = .T.
		Endif 
		
	Endif 

	If fChecaAcesso('RCOMIS')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif 

	If fChecaAcesso('RFATUR')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt 'F\<aturamento'


		Local lc_2H911BBMC
		lc_2H911BBMC = 'RFATUR'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBMC )
		Define Popup ( lc_2H911BBMC ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigReMnf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt '\<Movimenta' + CHR(231) + CHR(227) + 'o de Notas Fiscais'  Skip For WExist('SigReMnf')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGREMNF"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('SigReImp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt '\<Comparativo de Impostos'  Skip For WExist('SigReImp')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGREIMP"
			_BarN3 = .T.
		EndIf 
		
		If fChecaAcesso('SigReM3s')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt '\<Impress' + CHR(227) + 'o de Ficha Modelo 3'  Skip For WExist('SigReM3s')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGREM3S"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbmc(@Lc_2h911bbmc)

		If fChecaAcesso('SigReGnf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt 'Emiss' + CHR(227) + 'o Global de \<Nota Fiscal'  Skip For WExist('SigReGnf')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGREGNF"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReGdp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt 'Emiss' + CHR(227) + 'o Global de \<Duplicatas/Boletos'  Skip For WExist('SigReGdp')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGREGDP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReVcn')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt '\<Vencimento de Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SigReVcn')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGREVCN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReLpr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMC ) Prompt 'Lucro Presumido'  Skip For WExist('SigReLpr')
			On Selection Bar _ContN3 of ( lc_2H911BBMC ) DO MenuAbrirTela_4c WITH "SIGRELPR"
			_BarN3 = .T.
		Endif 
	Endif 
	
	If fChecaAcesso('RFATUR')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif 

	If fChecaAcesso('RETIQ')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt 'E\<tiquetas'

		Local lc_2H911BBMQ
		lc_2H911BBMQ = 'RETIQ'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBMQ )
		Define Popup ( lc_2H911BBMQ ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigPrEtq')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt 'Etiquetas \<Selecionadas'  Skip For wexist('SigPrEtq')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGPRETQ"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrRet')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt '\<Reimpress' + CHR(227) + 'o de Etiquetas Individuais'  Skip For wexist('SigPrRet')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGPRRET"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigImpFu')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt 'Etiquetas de Funcion' + CHR(225) + 'rios'  Skip For wexist('SigImpFu')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGIMPFU"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReOet') Or fChecaAcesso('SigCdOEt')
			=MenuDiv_4c_2h911bbmq(@Lc_2h911bbmq)
		Endif

		If fChecaAcesso('SigReOet')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt '\<Ocorr' + CHR(234) + 'ncias de Etiquetas'  Skip For WExist('SigReOet')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGREOET"
			_BarN3 = .T.
		Endif 
		If fChecaAcesso('SigCdOEt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt '\<Cadastro de Ocorr' + CHR(234) + 'ncias de Etiqueta'  Skip For WExist('SigCdOEt')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGCDOET"
			_BarN3 = .T.
		Endif 
		=MenuDiv_4c_2h911bbmq(@Lc_2h911bbmq)

		If fChecaAcesso('SIGPRENV')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt 'Impress' + CHR(227) + 'o de Etiquetas de Envelope'  Skip For WExist('SIGPRENV')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGPRENV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGRESED')
			=MenuDiv_4c_2h911bbmq(@Lc_2h911bbmq)		

			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMQ ) Prompt 'Rela' + CHR(231) + CHR(227) + 'o SEDEX'  Skip For WExist('SIGRESED')
			On Selection Bar _ContN3 of ( lc_2H911BBMQ ) DO MenuAbrirTela_4c WITH "SIGRESED"
			_BarN3 = .T.
		Endif 		
	Endif

	If fChecaAcesso('RETIQ')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif

	If fChecaAcesso('RPROD')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Industrial'


		Local lc_2H911BBMR
		lc_2H911BBMR = 'RPROD'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBMR )
		Define Popup ( lc_2H911BBMR ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigRePhi')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt '\<Analise OP'  Skip For WExist('SigRePhi')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPHI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt '\<Status da OP'  Skip For WExist('SigRePop')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPOP"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePmo')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt '\<Componentes OP'  Skip For WExist('SigRePmo')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPMO"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReCmp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Listagem de Composi' + CHR(231) + CHR(227) + 'o Por Movimenta' + CHR(231) + CHR(227) + 'o/OP'  Skip For WExist('SigReCmp')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGRECMP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePmp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Mater\<ial de Composi' + CHR(231) + CHR(227) + 'o Por Per' + CHR(237) + 'odo'  Skip For WExist('SigRePmp')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPMP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePpp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Rela' + CHR(231) + CHR(227) + 'o de Pe\<didos'  Skip For WExist('SigRePpp')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPPP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePto')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt '\<Total OP por Per' + CHR(237) + 'odo'  Skip For WExist('SigRePto')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPTO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePPd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt '\<An' + CHR(225) + 'lise OP Pendente'  Skip For WExist('SigRePPd')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPPD"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePPd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Analise OP \<Encerrada'  Skip For WExist('SigRePPd')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPPD", .T.,'SigRePPd'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePse')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'En\<velopes por Funcion' + CHR(225) + 'rio'  Skip For WExist('SigRePse')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPSE"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReDpD')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Ana\<lise de Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigReDpD')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREDPD"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReMpd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Ana\<lise de Produ' + CHR(231) + CHR(227) + 'o - E/S'  Skip For WExist('SigReMpd')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREMPD"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReDdp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Analise de \<Balan' + CHR(231) + 'o'  Skip For WExist('SigReDdp')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREDDP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReLec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Documentos de Encerramento'  Skip For WExist('SigReLec')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGRELEC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReLec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Encerra\<mentos n' + CHR(227) + 'o Recebidos'  Skip For WExist('SigReLec')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGRELEC", .T.,'SigReLec'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReMth')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Analise de M\<at' + CHR(233) + 'ria Prima'  Skip For WExist('SigReMth')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREMTH"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigReHev')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Analise Enve\<lope'  Skip For WExist('SigReHev')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREHEV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePfs')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Documentos por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigRePfs')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPFS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePts')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Estat' + CHR(237) + 'sti\<ca de Transfer' + CHR(234) + 'ncia'  Skip For WExist('SigRePts')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPTS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePce')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt '\<Aferi' + CHR(231) + CHR(227) + 'o de Envelopes'  Skip For WExist('SigRePce')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPCE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePco')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Aferi' + CHR(231) + CHR(227) + 'o de \<OP'  Skip For WExist('SigRePco')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPCO"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePis')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Co\<mponentes de Semi-Acabados'  Skip For WExist('SigRePis')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPIS"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePxs')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Prod\<utividade Por Setor'  Skip For WExist('SigRePxs')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPXS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePps')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Estat' + CHR(237) + 'stica de Produtividade Por Setor'  Skip For WExist('SigRePps')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPPS"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePrt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Relat' + CHR(243) + 'rio de Retrabal\<hos'  Skip For WExist('SigRePrt')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPRT"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePrd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Movimenta' + CHR(231) + CHR(227) + 'o \<Decomposta Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigRePrd')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPRD", .T.,'SigRePrdP'
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigReEvd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'A\<n' + CHR(225) + 'lise de Envelopes Duplicados'  Skip For WExist('SigReEvd')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREEVD"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGREPDS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR) Prompt 'An' + CHR(225) + 'lise de Distribui' + CHR(231) + CHR(227) + 'o de \<Servi' + CHR(231) + 'os'  Skip For WExist('SIGREPDS')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPDS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePcN')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'An' + CHR(225) + 'lise de Entradas / Sa' + CHR(237) + 'das de \<Consertos'  Skip For WExist('SigRePcN')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPCN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePob')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Analise de OS'  Skip For WExist('SigRePob')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPOB"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREPRN')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Demonstrativo de N' + CHR(227) + 'o Conformidades'  Skip For WExist('SIGREPRN')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREPRN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREOSG')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Analise de Op por Segmento'  Skip For WExist('SIGREOSG')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREOSG"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREAUP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'A\<utoriza' + CHR(231) + CHR(227) + 'o por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGREAUP')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREAUP"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGRETPS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Tempo por Setor'  Skip For WExist('SIGRETPS')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGRETPS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREFUN')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Rela' + CHR(231) + CHR(227) + 'o Tubos Fundi' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGREFUN')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREFUN"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGREATM')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'An' + CHR(225) + 'lise por Tipo de Material'  Skip For WExist('SIGREATM')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGREATM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGRENLT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Controle de Lotes'  Skip For WExist('SIGRENLT')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGRENLT"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGRECPM')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBMR, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBMR ) Prompt 'Compo\<si' + CHR(231) + CHR(227) + 'o por OP'  Skip For WExist('SIGRECPM')
			On Selection Bar _ContN3 of ( lc_2H911BBMR ) DO MenuAbrirTela_4c WITH "SIGRECPM"
			_BarN3 = .T.
		Endif 

	Endif 

	If fChecaAcesso('RPROD')
		=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)
	Endif 

	If fChecaAcesso('GERENCIAL')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Gerencial'


		Local lc_2H911BBN5
		lc_2H911BBN5 = 'GERENCIAL'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBN5 )
		Define Popup ( lc_2H911BBN5 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('SigReFxv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBN5 ) Prompt 'An' + CHR(225) + 'lise de Estoque por \<Faixa de Pre' + CHR(231) + 'o'  Skip For WExist('SigReFxv')
			On Selection Bar _ContN3 of ( lc_2H911BBN5 ) DO MenuAbrirTela_4c WITH "SIGREFXV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReMpr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBN5 ) Prompt 'Relat' + CHR(243) + 'rio de \<Movimenta' + CHR(231) + CHR(227) + 'o por Regi' + CHR(227) + 'o'  Skip For WExist('SigReMpr')
			On Selection Bar _ContN3 of ( lc_2H911BBN5 ) DO MenuAbrirTela_4c WITH "SIGREMPR"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbn5(@Lc_2h911bbn5)

		If fChecaAcesso('SigCdIcm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBN5 ) Prompt 'Cadastro de ' + CHR(205) + 'ndices de Co\<miss' + CHR(245) + 'es'  Skip For WExist('SigCdIcm')
			On Selection Bar _ContN3 of ( lc_2H911BBN5 ) DO MenuAbrirTela_4c WITH "SIGCDICM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGRELUC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBN5 ) Prompt 'Lucratividade por Movimenta' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGRELUC')
			On Selection Bar _ContN3 of ( lc_2H911BBN5 ) DO MenuAbrirTela_4c WITH "SIGRELUC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREMPV')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBN5 ) Prompt 'Mapa de Vendas'  Skip For WExist('SIGREMPV')
			On Selection Bar _ContN3 of ( lc_2H911BBN5 ) DO MenuAbrirTela_4c WITH "SIGREMPV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGRETAR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBN5 ) Prompt 'Designer de Produtos'  Skip For WExist('SIGRETAR')
			On Selection Bar _ContN3 of ( lc_2H911BBN5 ) DO MenuAbrirTela_4c WITH "SIGRETAR"
			_BarN3 = .T.
		Endif 

	Endif 

	If fChecaAcesso('DOCFISCAIS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Documentos Fiscais'
			
		Local lc_2H911BBFE
		lc_2H911BBFE = 'DOCFISCAIS'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBFE )
		Define Popup ( lc_2H911BBFE ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		
		If fChecaAcesso('SigCdCnf')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFE ) Prompt '\<Notas Fiscais'  Skip For WExist('SigCdCnf')
			On Selection Bar _ContN3 of ( lc_2H911BBFE ) DO MenuAbrirTela_4c WITH "SIGCDCNF"
			_BarN3 = .T.
		Endif

		=MenuDiv_4c_2h911bbfe(@Lc_2h911bbfe)

		If fChecaAcesso([INTNFE])
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBFE, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBFE ) Prompt '\<Integra' + CHR(231) + CHR(227) + 'o NFe'

			Local lc_2H911BBFF
			lc_2H911BBFF = 'INTNFE'
			On Bar _ContN3 of ( lc_2H911BBFE ) Activate Popup ( lc_2H911BBFF )
			Define Popup ( lc_2H911BBFF ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.

			If fChecaAcesso('SigPrNfe')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBFF, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBFF ) Prompt '\<Gera' + CHR(231) + CHR(227) + 'o de Arquivos NF-e'  Skip For WExist('SigPrNfe')
				On Selection Bar _ContN4 of ( lc_2H911BBFF ) DO MenuAbrirTela_4c WITH "SIGPRNFE"
				_BarN4 = .T.
			Endif

			If fChecaAcesso('SIGPRNSE')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBFF, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBFF ) Prompt 'Gera' + CHR(231) + CHR(227) + 'o de Arquivos NF\<S-e Municipais'  Skip For WExist('SIGPRNSE')
				On Selection Bar _ContN4 of ( lc_2H911BBFF ) DO MenuAbrirTela_4c WITH "SIGPRNSE"
				_BarN4 = .T.
			Endif 
		Endif 
	Endif 

	If fChecaAcesso('RLOCAIS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK , @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt '\<Locais'

		Local lc_2H911BBNN
		lc_2H911BBNN = 'RLOCAIS'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BBNN )
		Define Popup ( lc_2H911BBNN ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigOpPop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBNN, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBNN ) Prompt '\<Transfer' + CHR(234) + 'ncia Entre Locais'  Skip For WExist('SigOpPop')
			On Selection Bar _ContN3 of ( lc_2H911BBNN ) DO MenuAbrirTela_4c WITH "SIGOPPOP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReRst')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBNN, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBNN ) Prompt 'Rastreabilidade de Locais'  Skip For WExist('SigReRst')
			On Selection Bar _ContN3 of ( lc_2H911BBNN ) DO MenuAbrirTela_4c WITH "SIGRERST"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReRstBX')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBNN, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBNN ) Prompt 'Rastreabilidade de Locais (Baixados)'  Skip For WExist('SigReRstBX')
			On Selection Bar _ContN3 of ( lc_2H911BBNN ) DO MenuAbrirTela_4c WITH "SIGRERST", .T.,'SigReRstBX'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRePcl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBNN, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBNN ) Prompt 'Rastreabilidade de Locais (Produ' + CHR(231) + CHR(227) + 'o)'  Skip For WExist('SigRePcl')
			On Selection Bar _ContN3 of ( lc_2H911BBNN ) DO MenuAbrirTela_4c WITH "SIGREPCL"
			_BarN3 = .T.
		Endif
	EndIf

	=MenuDiv_4c_2h911bbkk(@Lc_2h911bbkk)

	If fChecaAcesso('RPTCUSTOM')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK , @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBKK ) Prompt "\<Customizados"

		Local lc_2H911BRPT
		lc_2H911BRPT = 'RPTCUSTOM'
		On Bar _ContN2 of ( lc_2H911BBKK ) Activate Popup ( lc_2H911BRPT )
		Define Popup ( lc_2H911BRPT ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('SIGRERPT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BRPT, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BRPT ) Prompt [Relat] + CHR(243) + [rios Customizados]  Skip For WExist('SIGRERPT')
			On Selection Bar _ContN3 of ( lc_2H911BRPT ) DO MenuAbrirTela_4c WITH "SIGRERPT"
			_BarN3 = .T.
		EndIf 
	EndIf
EndIf
EndProc

Procedure Menu_4c_CRM
Local lc_2H911BBO1
lc_2H911BBO1 = 'CRM'

If fChecaAcesso([CRM])
	Define Pad (lc_2H911BBO1) of _MSysMenu Prompt 'CR\<M'  Key ALT+M
	On Pad (lc_2H911BBO1) of _MSysMenu Activate Popup (lc_2H911BBO1)
	Define Popup (lc_2H911BBO1) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If fChecaAcesso([CLIENTES])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBO1, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBO1 ) Prompt '\<Clientes'


		Local lc_2H911BBO2
		lc_2H911BBO2 = 'CLIENTES'
		On Bar _ContN2 of ( lc_2H911BBO1 ) Activate Popup ( lc_2H911BBO2 )
		Define Popup ( lc_2H911BBO2 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdMcl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO2, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO2 ) Prompt '\<Clientes'  Skip For WExist('SigCdMcl')
			On Selection Bar _ContN3 of ( lc_2H911BBO2 ) DO MenuAbrirTela_4c WITH "SIGCDCTA", '1','SigCdMcl'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReLcl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO2, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO2 ) Prompt '\<Rela' + CHR(231) + CHR(227) + 'o de Clientes'  Skip For WExist('SigReLcl')
			On Selection Bar _ContN3 of ( lc_2H911BBO2 ) DO MenuAbrirTela_4c WITH "SIGRELCL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigRecch')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO2, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO2 ) Prompt 'Car\<teira de Clientes'  Skip For WExist('SigRecch')
			On Selection Bar _ContN3 of ( lc_2H911BBO2 ) DO MenuAbrirTela_4c WITH "SIGRECCH"
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso([MALADIRETA])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBO1, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBO1 ) Prompt 'Mailin\<g'

		Local lc_2H911BBO3
		lc_2H911BBO3 = 'MALADIRETA'
		On Bar _ContN2 of ( lc_2H911BBO1 ) Activate Popup ( lc_2H911BBO3 )
		Define Popup ( lc_2H911BBO3 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigMlMlm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt 'Sele' + CHR(231) + CHR(227) + 'o de Filtros de \<Mailing'  Skip For WExist('SigMlMlm')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGMLMLM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigMdMll')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt 'Sele' + CHR(231) + CHR(227) + 'o \<Manual de Mailing'  Skip For WExist('SigMdMll')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGMDMLL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReIpe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt '\<Impress' + CHR(227) + 'o de Etiquetas'  Skip For WExist('SigReIpe')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGREIPE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigReIpr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt '\<Relat' + CHR(243) + 'rio de Mailing'  Skip For WExist('SigReIpr')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGREIPR"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGREIPS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt '\<Agenda de Mailing'  Skip For WExist('SIGREIPS')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGREIPS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrMlu')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt '\<Unifica' + CHR(231) + CHR(227) + 'o de Mailing'  Skip For WExist('SigPrMlu')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGPRMLU"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('SIGMKTCL')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt '\<Telemarketing'  Skip For WExist('SIGMKTCL')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGMKTCL"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDSIT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO3 ) Prompt '\<Situa' + CHR(231) + CHR(245) + 'es de Telemarketing'  Skip For WExist('SIGCDSIT')
			On Selection Bar _ContN3 of ( lc_2H911BBO3 ) DO MenuAbrirTela_4c WITH "SIGCDSIT"
			_BarN3 = .T.
		Endif 
		
	Endif

	If fChecaAcesso([SAC])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBO1, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBO1 ) Prompt '\<SAC'

		Local lc_2H911BBO4
		lc_2H911BBO4 = 'SAC'
		On Bar _ContN2 of ( lc_2H911BBO1 ) Activate Popup ( lc_2H911BBO4 )
		Define Popup ( lc_2H911BBO4 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigAtSac')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt '\<Atendimento'  Skip For WExist('SigAtSac')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGATSAC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigAtCrp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Relat' + CHR(243) + 'rio de \<Pend' + CHR(234) + 'ncias'  Skip For WExist('SigAtCrp')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGATCRP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigAtCrt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Relat' + CHR(243) + 'rios de A\<tendimento'  Skip For WExist('SigAtCrt')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGATCRT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGREPAT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Relat' + CHR(243) + 'rios Pesquisa de Atendimento'  Skip For WExist('SIGREPAT')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGREPAT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigAtCla')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Cadastro de \<Classifica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigAtCla')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGATCLA"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCDMTV')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Cadastro de \<Motivos'  Skip For WExist('SIGCDMTV')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGCDMTV"
			_BarN3 = .T.
		Endif 
			
		If fChecaAcesso('SigAtAcs')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Acompanhamento do SAC'  Skip For WExist('SigAtAcs')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGATACS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigAtAop')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Opera' + CHR(231) + CHR(245) + 'es SAC'  Skip For WExist('SigAtAop')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGATAOP"
			_BarN3 = .T.
		EndIf
		
		If fChecaAcesso('SIGCDPAT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBO4, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBO4 ) Prompt 'Cadastro de \<Pesquisa de Atendimento'  Skip For WExist('SIGCDPAT')
			On Selection Bar _ContN3 of ( lc_2H911BBO4 ) DO MenuAbrirTela_4c WITH "SIGCDPAT"
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso([PROPAGANDA])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBO1, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBO1 ) Prompt '\<Publicidade'


		Local lc_2H911BBOG
		lc_2H911BBOG = 'PROPAGANDA'
		On Bar _ContN2 of ( lc_2H911BBO1 ) Activate Popup ( lc_2H911BBOG )
		Define Popup ( lc_2H911BBOG ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdPrm')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOG, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOG ) Prompt '\<Promo' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigCdPrm')
			On Selection Bar _ContN3 of ( lc_2H911BBOG ) DO MenuAbrirTela_4c WITH "SIGCDPRM"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdPub')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOG, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOG ) Prompt 'P\<ublicidade'  Skip For WExist('SigCdPub')
			On Selection Bar _ContN3 of ( lc_2H911BBOG ) DO MenuAbrirTela_4c WITH "SIGCDPUB"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigRePbc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOG, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOG ) Prompt 'Formas de Pu\<blicidade'  Skip For WExist('SigRePbc')
			On Selection Bar _ContN3 of ( lc_2H911BBOG ) DO MenuAbrirTela_4c WITH "SIGREPBC"
			_BarN3 = .T.
		Endif
	Endif

	If fChecaAcesso([CLASSIFICA])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBO1, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBO1 ) Prompt 'C\<lassifica' + CHR(231) + CHR(227) + 'o'


		Local lc_2H911BBOH
		lc_2H911BBOH = 'CLASSIFICA'
		On Bar _ContN2 of ( lc_2H911BBO1 ) Activate Popup ( lc_2H911BBOH )
		Define Popup ( lc_2H911BBOH ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdCco')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOH, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOH ) Prompt 'C\<lassifica' + CHR(231) + CHR(227) + 'o de Clientes'  Skip For WExist('SigCdCco')
			On Selection Bar _ContN3 of ( lc_2H911BBOH ) DO MenuAbrirTela_4c WITH "SIGCDCCO", .t.
			_BarN3 = .T.
		Endif 

	Endif 

	If fChecaAcesso([NEGOCIA])
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBO1, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBO1 ) Prompt '\<Negocia' + CHR(231) + CHR(227) + 'o'


		Local lc_2H911BBOI
		lc_2H911BBOI = 'NEGOCIA'
		On Bar _ContN2 of ( lc_2H911BBO1 ) Activate Popup ( lc_2H911BBOI )
		Define Popup ( lc_2H911BBOI ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdMda')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBOI, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBOI ) Prompt '\<Motivos de Desconto/Acr' + CHR(233) + 'scimo'  Skip For WExist('SigCdMda')
			On Selection Bar _ContN3 of ( lc_2H911BBOI ) DO MenuAbrirTela_4c WITH "SIGCDMDA"
			_BarN3 = .T.
		Endif 

	Endif 

Endif 
EndProc

Procedure Menu_4c_PESSOAL
Local lc_2H911BBOW
lc_2H911BBOW = 'PESSOAL'

If fChecaAcesso('Pessoal')
	Define Pad (lc_2H911BBOW) of _MSysMenu Prompt 'Pess\<oais'  Key ALT+O
	On Pad (lc_2H911BBOW) of _MSysMenu Activate Popup (lc_2H911BBOW)
	Define Popup (lc_2H911BBOW) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	If fChecaAcesso('SigCdCar')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBOW ) Prompt 'C\<argos'  Skip For WExist('SigCdCar')
		On Selection Bar _ContN2 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDCAR"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigCdDpt')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBOW ) Prompt '\<Departamentos'  Skip For WExist('SigCdDpt')
		On Selection Bar _ContN2 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDDPT"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigCdUsu')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBOW, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBOW ) Prompt '\<Usu' + CHR(225) + 'rios'  Skip For WExist('SigCdUsu')
		On Selection Bar _ContN2 of ( lc_2H911BBOW ) DO MenuAbrirTela_4c WITH "SIGCDUSU"
		_BarN2 = .T.
	Endif 

Endif 
EndProc

Procedure Menu_4c_UTILITARIO
Local lc_2H911BBPE
lc_2H911BBPE = 'FERRAMENTAS'

If fChecaAcesso('FERRAMENTA')
	Define Pad (lc_2H911BBPE) of _MSysMenu Prompt 'Ferramen\<tas'  Key alt+t
	On Pad (lc_2H911BBPE) of _MSysMenu Activate Popup (lc_2H911BBPE)
	Define Popup (lc_2H911BBPE) Margin 
	_ContN2 = 0
	_BarN2  = .F.
	=MenuDiv_4c_2h911bbpe(@Lc_2h911bbpe)

	If fChecaAcesso('SigOpBlo')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Bloqueio'  Skip For WExist('SigOpBlo')
		On Selection Bar _ContN2 of ( lc_2H911BBPE ) DO MenuAbrirTela_4c WITH "SIGOPBLO"
		_BarN2 = .T.
	Endif

	=MenuDiv_4c_2h911bbpe(@Lc_2h911bbpe)

	If fChecaAcesso('INTEGRACAO')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Integra' + CHR(231) + CHR(227) + 'o'

		Local lc_2H911BBPF
		lc_2H911BBPF = 'INTEGRACAO'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBPF )
		Define Popup ( lc_2H911BBPF ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.

		If fChecaAcesso('INTCONTAB')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBPF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBPF ) Prompt 'Interface Con\<t' + CHR(225) + 'bil'


			Local lc_2H911BBPR
			lc_2H911BBPR = 'INTCONTAB'
			On Bar _ContN3 of ( lc_2H911BBPF ) Activate Popup ( lc_2H911BBPR )
			Define Popup ( lc_2H911BBPR ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			If fChecaAcesso('SigPrIct')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPR, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPR ) Prompt '\<Integra' + CHR(231) + CHR(227) + 'o Cont' + CHR(225) + 'bil'  Skip For WExist('SigPrIct')
				On Selection Bar _ContN4 of ( lc_2H911BBPR ) DO MenuAbrirTela_4c WITH "SIGPRICT"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SigPrItb')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPR, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPR ) Prompt 'In\<tegra' + CHR(231) + CHR(227) + 'o Cont' + CHR(225) + 'bil Total'  Skip For WExist('SigPrItb')
				On Selection Bar _ContN4 of ( lc_2H911BBPR ) DO MenuAbrirTela_4c WITH "SIGPRITB"
				_BarN4 = .T.
			Endif 
		Endif 
		
		If fChecaAcesso('INTALTDATA')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBPF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBPF ) Prompt 'Integra' + CHR(231) + CHR(227) + 'o \<AlterData'
		
			Local lc_2H911BBPD
			lc_2H911BBPD = 'INTALTDATA'
			On Bar _ContN3 of ( lc_2H911BBPF ) Activate Popup ( lc_2H911BBPD )
			Define Popup ( lc_2H911BBPD ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			
			If fChecaAcesso('SIGIMEVE')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPD, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPD ) Prompt '\<Importa' + CHR(231) + CHR(227) + 'o de Eventos ALTERDATA'  Skip For WExist('SIGIMEVE')
				On Selection Bar _ContN4 of ( lc_2H911BBPD ) DO MenuAbrirTela_4c WITH "SIGIMEVE"
				_BarN4 = .T.
			Endif
			
			If fChecaAcesso('SIGCDEVE')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPD, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPD ) Prompt '\<Cadastro de Eventos ALTERDATA'  Skip For WExist('SIGCDEVE')
				On Selection Bar _ContN4 of ( lc_2H911BBPD ) DO MenuAbrirTela_4c WITH "SIGCDEVE"
				_BarN4 = .T.
			Endif
			
			If fChecaAcesso('SIGALTDT')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPD, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPD ) Prompt '\<Integra' + CHR(231) + CHR(227) + 'o ALTERDATA'  Skip For WExist('SIGALTDT')
				On Selection Bar _ContN4 of ( lc_2H911BBPD ) DO MenuAbrirTela_4c WITH "SIGALTDT"
				_BarN4 = .T.
			EndIf
			
			
		EndIf 
		
		If fChecaAcesso('INTVTEX')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBPF, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBPF ) Prompt 'Interface \<VTEX'


			Local lc_2H911BBPV
			lc_2H911BBPV = 'INTVTEX'
			On Bar _ContN3 of ( lc_2H911BBPF ) Activate Popup ( lc_2H911BBPV )
			Define Popup ( lc_2H911BBPV ) Margin Shadow 
			_BarN3 = .T.
			_ContN4 = 0
			_BarN4  = .F.
			
			If fChecaAcesso('SIGVTCFG')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPV ) Prompt '\<Painel de Configura' + CHR(231) + CHR(227) + 'o VTEX'  Skip For WExist('SIGVTCFG')
				On Selection Bar _ContN4 of ( lc_2H911BBPV ) DO MenuAbrirTela_4c WITH "SIGVTCFG"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SIGCDRGR')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPV ) Prompt '\<Regras de E-Commerce'  Skip For WExist('SIGCDRGR')
				On Selection Bar _ContN4 of ( lc_2H911BBPV ) DO MenuAbrirTela_4c WITH "SIGCDRGR"
				_BarN4 = .T.
			Endif 

			If fChecaAcesso('SIGVTEX')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPV ) Prompt '\<Integra' + CHR(231) + CHR(227) + 'o VTEX'  Skip For WExist('SIGVTEX')
				On Selection Bar _ContN4 of ( lc_2H911BBPV ) DO MenuAbrirTela_4c WITH "SIGVTEX"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SIGVTSLD')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPV ) Prompt 'Integra' + CHR(231) + CHR(227) + 'o VTEX Tabelas Auxiliares'  Skip For WExist('SIGVTSLD')
				On Selection Bar _ContN4 of ( lc_2H911BBPV ) DO MenuAbrirTela_4c WITH "SIGVTSLD"
				_BarN4 = .T.
			Endif 
			
			If fChecaAcesso('SIGPRVTX')
				_ContN4 = _ContN4 + 1
				= MenuChecarSub_4c(@lc_2H911BBPV, @_ContN4)
				Define Bar _ContN4 of ( lc_2H911BBPV ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de SKUs Dispon' + CHR(237) + 'veis na VTEX'  Skip For WExist('SIGPRVTX')
				On Selection Bar _ContN4 of ( lc_2H911BBPV ) DO MenuAbrirTela_4c WITH "SIGPRVTX"
				_BarN4 = .T.
			Endif 
			
		Endif 
		
	Endif 

	=MenuDiv_4c_2h911bbpe(@Lc_2h911bbpe)

	If fChecaAcesso('ACESSO')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Acesso'


		Local lc_2H911BBQO
		lc_2H911BBQO = 'ACESSO'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBQO )
		Define Popup ( lc_2H911BBQO ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('sigcdacu')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso de \<Usu' + CHR(225) + 'rios (Supervisor)'  Skip For WExist('sigcdacu')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGCDACU"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('sigcdacg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso de \<Grupos'  Skip For WExist('sigcdacg')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGCDACG"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('sigacgrp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso de Grupos \<Simplificado'  Skip For WExist('sigacgrp')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGACGRP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso([SIGRECTL]) And (gc_4c_UsuarioLogado = [4CONTROL])
			_ContN3 = _ContN3 + 1
			=MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of (lc_2H911BBQO) Prompt [Relat] + CHR(243) + [rio Mensal de Acessos] Skip For WExist([SIGRECTL])
			On Selection Bar _ContN3 of (lc_2H911BBQO) DO MenuAbrirTela_4c WITH "SIGRECTL"
			_BarN3 = .T.
		EndIf
		
		If fChecaAcesso('SigReAac')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Relat' + CHR(243) + 'rio de Altera' + CHR(231) + CHR(227) + 'o de Acessos'  Skip For WExist('SigReAac')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGREAAC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDICN')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt '\<Icones de Acesso'  Skip For WExist('SIGCDICN')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGCDICN"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDACE')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso de \<Empresas'  Skip For WExist('SIGCDACE')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGCDACE"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGACPRO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso de \<Produtos'  Skip For WExist('SIGACPRO')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGACPRO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGACGCT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso Grupo \<Cont' + CHR(225) + 'bil'  Skip For WExist('SIGACGCT')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGACGCT"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigAcCcr')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso de Conta Co\<rrente'  Skip For WExist('SigAcCcr')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGACCCR"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpCac')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Co\<nsulta de Acesso'  Skip For WExist('SigOpCac')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGOPCAC"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGACIMP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acesso I\<mpressora'  Skip For WExist('SIGACIMP')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGACIMP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('sigopclg')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt '\<Log de Transa' + CHR(231) + CHR(245) + 'es'  Skip For WExist('sigopclg')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGOPCLG"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigOpCau')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt '\<Acesso de Grupos e Usu' + CHR(225) + 'rios'  Skip For WExist('SigOpCau')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGOPCAU"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Acess\<os a Consulta Generica de Situacao'  Skip For WExist('SigCdCec')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGCDCEC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrSdd')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt '\<Senha do Dia'  Skip For WExist('SigPrSdd')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGPRSDD"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigCdSen')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Senha Diaria Por \<Usuarios'  Skip For WExist('SigCdSen')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGCDSEN"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigPrSddP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Senha do \<Dia Produ' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SigPrSddP')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGPRSDD", .T.,'SigPrSddP'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGPRSND')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Senha Livre'  Skip For WExist('SIGPRSND')
			On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGPRSND"
			_BarN3 = .T.
		Endif 
		
*!*			If fChecaAcesso('SIGPRSEN') And .F.
*!*				_ContN3 = _ContN3 + 1
*!*				= MenuChecarSub_4c(@lc_2H911BBQO, @_ContN3)
*!*				Define Bar _ContN3 of ( lc_2H911BBQO ) Prompt 'Senha 4Control'  Skip For WExist('SIGPRSEN')
*!*				On Selection Bar _ContN3 of ( lc_2H911BBQO ) DO MenuAbrirTela_4c WITH "SIGPRSEN"
*!*				_BarN3 = .T.
*!*			Endif 
		
	Endif 

	=MenuDiv_4c_2h911bbpe(@Lc_2h911bbpe)

	If fChecaAcesso('ESTRUTURA') And .F.
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Estrutura de dados'
		
		Local lc_2H911BBQP
		lc_2H911BBQP = 'ESTRUTURA'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBQP )
		Define Popup ( lc_2H911BBQP ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigPrEst') Or Alltrim(Upper(gc_4c_UsuarioLogado)) = '4CONTROL'
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQP, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQP ) Prompt '\<Gera Estrutura'  Skip For WExist('SigPrEst')
			On Selection Bar _ContN3 of ( lc_2H911BBQP ) DO MenuAbrirTela_4c WITH "SIGPREST"
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso('CONFIG')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Configura' + CHR(231) + CHR(227) + 'o'


		Local lc_2H911BBQQ
		lc_2H911BBQQ = 'CONFIG'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBQQ )
		Define Popup ( lc_2H911BBQQ ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigParam' , 'ADMIN') Or fChecaAcesso('SigParam', 'USUARIO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Par' + CHR(226) + 'metros do Sistema'  Skip For WExist('SigParam') Or (!Wexist([CLASSOPPEN]) And _Screen.FormCount > 1) Or (Wexist([CLASSOPPEN]) And _Screen.FormCount > 2)
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGPARAM"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdTpe')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Tipos de Etiquetas de Produto'  Skip For WExist('SigCdTpe')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDTPE"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdNfl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Nota Fiscal'  Skip For WExist('SigCdNfl')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDNFL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpCbl')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Boleto Banc' + CHR(225) + 'rio'  Skip For WExist('SigOpCbl')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGOPCBL"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdCfb')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt 'B\<oletos Banc' + CHR(225) + 'rios (Cond. de Pagto.)'  Skip For WExist('SigCdCfb')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDCFB"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdDup')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Duplicata'  Skip For WExist('SigCdDup')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDDUP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdFis')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Impressora Fiscal'  Skip For WExist('SigCdFis')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDFIS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigCdImp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt 'I\<mpressoras'  Skip For WExist('SigCdImp')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDIMP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGOPCPE')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt 'Po\<rta de Comunica' + CHR(231) + CHR(227) + 'o'  Skip For WExist('SIGOPCPE')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGOPCPE"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigCdChmC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Configura' + CHR(231) + CHR(227) + 'o Cheque Matricial'  Skip For WExist('SigCdChmC')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDCHM", .F.,'SIGCDCHM'
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SIGCDICO')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt 'Icon\<es do Sistema'  Skip For WExist('SIGCDICO')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDICO"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGCDUSA')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBQQ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBQQ ) Prompt '\<Usu' + CHR(225) + 'rios Autom' + CHR(225) + 'ticos (Movimenta' + CHR(231) + CHR(245) + 'es)'  Skip For WExist('SIGCDUSA')
			On Selection Bar _ContN3 of ( lc_2H911BBQQ ) DO MenuAbrirTela_4c WITH "SIGCDUSA"
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso('SigComm')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Janela de Comando'  Skip For WExist('SigComm')
		On Selection Bar _ContN2 of ( lc_2H911BBPE ) DO MenuAbrirTela_4c WITH "SIGCOMM"
		_BarN2 = .T.
	Endif 

	If fChecaAcesso('SigCdRpt')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Customiza' + CHR(231) + CHR(227) + 'o de Relat' + CHR(243) + 'rios 4REPORT'  Skip For WExist('SIGCDRPT')
		On Selection Bar _ContN2 of ( lc_2H911BBPE ) DO MenuAbrirTela_4c WITH "SIGCDRPT"
		_BarN2 = .T.
	Endif
	
	=MenuDiv_4c_2h911bbpe(@Lc_2h911bbpe)

	If fChecaAcesso('TRANSPORTE')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt 'Tra\<nsportes'

		Local lc_2H911BBR3
		lc_2H911BBR3 = 'TRANSPORTE'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBR3 )
		Define Popup ( lc_2H911BBR3 ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigCdTpt')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBR3, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBR3 ) Prompt '\<Cadastro de Transportes'  Skip For WExist('SigCdTpt')
			On Selection Bar _ContN3 of ( lc_2H911BBR3 ) DO MenuAbrirTela_4c WITH "SIGCDTPT"
			_BarN3 = .T.
		Endif 
	Endif 

	If fChecaAcesso('TRANSPM')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt 'Transporte \<Mov Estoque'


		Local lc_2H911BBRI
		lc_2H911BBRI = 'TRANSPM'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBRI )
		Define Popup ( lc_2H911BBRI ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigTrEnv')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRI, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRI ) Prompt '\<Transporte de Dados'  Skip For WExist('SigTrEnv')
			On Selection Bar _ContN3 of ( lc_2H911BBRI ) DO MenuAbrirTela_4c WITH "SIGTRENV"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigTrRec')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRI, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRI ) Prompt '\<Recep' + CHR(231) + CHR(227) + 'o de Dados'  Skip For WExist('SigTrRec')
			On Selection Bar _ContN3 of ( lc_2H911BBRI ) DO MenuAbrirTela_4c WITH "SIGTRREC"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbri(@Lc_2h911bbri)

		If fChecaAcesso('SigCdTme')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRI, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRI ) Prompt '\<Cadastro Transporte'  Skip For WExist('SigCdTme')
			On Selection Bar _ContN3 of ( lc_2H911BBRI ) DO MenuAbrirTela_4c WITH "SIGCDTME"
			_BarN3 = .T.
		Endif 

	Endif 

	=MenuDiv_4c_2h911bbpe(@Lc_2h911bbpe)

	If fChecaAcesso('PROCDADOS')
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 of ( lc_2H911BBPE ) Prompt '\<Processamento de Dados'


		Local lc_2H911BBRJ
		lc_2H911BBRJ = 'PROCDADOS'
		On Bar _ContN2 of ( lc_2H911BBPE ) Activate Popup ( lc_2H911BBRJ )
		Define Popup ( lc_2H911BBRJ ) Margin Shadow 
		_BarN2 = .T.
		_ContN3 = 0
		_BarN3  = .F.
		If fChecaAcesso('SigPrCcc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt '\<Rec' + CHR(225) + 'lculo Saldo'  Skip For WExist('SigPrCcc')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRCCC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrRsa')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Recalculo de Saldo de \<Produtos'  Skip For WExist('SigPrRsa')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRRSA"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrRss') 
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Recalculo de Saldo de \<Contas'  Skip For WExist('SigPrRss')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRRSS"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrRcu')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Rec' + CHR(225) + 'lculo de Cus\<to de Produtos'  Skip For WExist('SigPrRcu')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRRCU"
			_BarN3 = .T.
		Endif 

		=MenuDiv_4c_2h911bbrj(@Lc_2h911bbrj)

		If fChecaAcesso('SigPrCcp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt '\<Rec' + CHR(225) + 'lculo de Pre' + CHR(231) + 'os'  Skip For WExist('SigPrCcp')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRCCP"
			_BarN3 = .T.
		Endif 


		If fChecaAcesso('SigPrMdp')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt '\<Muda Produto'  Skip For WExist('SigPrMdp')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRMDP"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrMdpS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Produto \<Sem Cadastro'  Skip For WExist('SigPrMdpS')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRMDP", .T.,'SIGPRMDPS'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrMdpB')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Produto - \<Manter Barra'  Skip For WExist('SigPrMdpB')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRMDP", .F.,'SIGPRMDPB'
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigOpBcb')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt '\<Baixa C' + CHR(243) + 'digo de Barras'  Skip For WExist('SigOpBcb')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGOPBCB"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrDsc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Tradu' + CHR(231) + CHR(227) + 'o de Produtos'  Skip For WExist('SigPrDsc')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRDSC"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrMdc')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'M\<uda Conta'  Skip For WExist('SigPrMdc')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRMDC"
			_BarN3 = .T.
		Endif

		=MenuDiv_4c_2h911bbrj(@Lc_2h911bbrj)

		If fChecaAcesso('SigOpNch')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Numera' + CHR(231) + CHR(227) + 'o de C\<heques'  Skip For WExist('SigOpNch')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGOPNCH"
			_BarN3 = .T.
		Endif

		If fChecaAcesso('SigPrIma')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de Imagens de Produtos'  Skip For WExist('SigPrIma')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRIMA"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SigPrIla')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de Planilhas'  Skip For WExist('SigPrIla')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRILA"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SigOpMet')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de Planilha de Metas'  Skip For WExist('SigPrIla')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGOPMET"
			_BarN3 = .T.
		ENDIF
		
		If fChecaAcesso('SIGCDIBP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de planilhas IBPT'  Skip For WExist('SIGCDIBP')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGCDIBP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGFIC52')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Gera' + CHR(231) + CHR(227) + 'o Hist' + CHR(243) + 'rico RFD para Portaria Cotepe 52'  Skip For WExist('SIGFIC52')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGFIC52"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGPRMEI')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Processamento Sis e-Commerce'  Skip For WExist('SIGPRMEI')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRMEI"
			_BarN3 = .T.
		Endif 

		If fChecaAcesso('SIGPRIMP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de Dados'  Skip For WExist('SIGPRIMP')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGPRIMP"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGBLCTA')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Processamento para Blo\<queio de Contas'  Skip For WExist('SIGBLCTA')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGBLCTA"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGMVCMV')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Processamento para \<Lan' + CHR(231) + 'amentos de Centro de Custo'  Skip For WExist('SIGMVCMV')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGMVCMV"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGATCEP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Processamento para Atualizar a Base de CEP'  Skip For WExist('SIGATCEP')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGATCEP"
			_BarN3 = .T.
		Endif 		
		
		If fChecaAcesso('SIGMDETQ')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Cor / Tamanho da Etiqueta'  Skip For WExist('SIGMDETQ')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGMDETQ"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGMDSTS')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Status'  Skip For WExist('SIGMDSTS')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGMDSTS"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGMDVLR')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Valor'  Skip For WExist('SIGMDVLR')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGMDVLR"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGMDVND')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Vendedor'  Skip For WExist('SIGMDVND')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGMDVND"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('SIGMDEMP')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Muda Empresa Destino'  Skip For WExist('SIGMDEMP')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGMDEMP"
			_BarN3 = .T.
		Endif
		
		If fChecaAcesso('c')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Deleta Movimenta' + CHR(231) + CHR(245) + 'es'  Skip For WExist('SIGDELMV')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGDELMV"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGCARCC')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Importa' + CHR(231) + CHR(227) + 'o de Planilha de Cart' + CHR(245) + 'es e Cheque'  Skip For WExist('SIGCARCC')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGCARCC"
			_BarN3 = .T.
		Endif 
		
		If fChecaAcesso('SIGNFCCT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Processamento para Executar Processos NFCe'  Skip For WExist('SIGNFCCT')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGNFCCT"
			_BarN3 = .T.
		Endif	
		
		If fChecaAcesso('SIGOPRBT')
			_ContN3 = _ContN3 + 1
			= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
			Define Bar _ContN3 of ( lc_2H911BBRJ ) Prompt 'Lancamento de Rebate'  Skip For WExist('SIGOPRBT')
			On Selection Bar _ContN3 of ( lc_2H911BBRJ ) DO MenuAbrirTela_4c WITH "SIGOPRBT"
			_BarN3 = .T.
		Endif	
	Endif 
Endif 
EndProc

Procedure MenuDiv_4c_2H911BBEH (lc_2H911BBEH)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEH, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBEH) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBEI (lc_2H911BBEI)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBEI, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBEI) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBFE (lc_2H911BBFE)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBFE, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBFE) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBFF (lc_2H911BBFF)
	If _BarN4
		_ContN4 = _ContN4 + 1
		= MenuChecarSub_4c(@lc_2H911BBFF, @_ContN4)
		Define Bar _ContN4 Of (lc_2H911BBFF) Prompt '\-'
		_BarN4 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBFT (lc_2H911BBFT)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBFT, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBFT) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBFW (lc_2H911BBFW)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBFW, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBFW) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBG8 (lc_2H911BBG8)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBG8, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBG8) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBG9 (lc_2H911BBG9)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBG9, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBG9) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBGB (lc_2H911BBGB)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBGB, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBGB) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBGO (lc_2H911BBGO)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBGO, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBGO) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBH3 (lc_2H911BBH3)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBH3, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBH3) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBH4 (lc_2H911BBH4)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBH4, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBH4) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBH6 (lc_2H911BBH6)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBH6, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBH6) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBHK (lc_2H911BBHK)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBHK, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBHK) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBID (lc_2H911BBID)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBID, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBID) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBIU (lc_2H911BBIU)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBIU, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBIU) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBJP (lc_2H911BBJP)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBJP, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBJP) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBK6 (lc_2H911BBK6)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBK6, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBK6) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBKK (lc_2H911BBKK)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBKK, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBKK) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBKL (lc_2H911BBKL)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBKL, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBKL) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBKZ (lc_2H911BBKZ)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBKZ, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBKZ) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBLU (lc_2H911BBLU)
	If _BarN4
		_ContN4 = _ContN4 + 1
		= MenuChecarSub_4c(@lc_2H911BBLU, @_ContN4)
		Define Bar _ContN4 Of (lc_2H911BBLU) Prompt '\-'
		_BarN4 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBMA (lc_2H911BBMA)
	If _BarN4
		_ContN4 = _ContN4 + 1
		= MenuChecarSub_4c(@lc_2H911BBMA, @_ContN4)
		Define Bar _ContN4 Of (lc_2H911BBMA) Prompt '\-'
		_BarN4 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBMC (lc_2H911BBMC)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBMC, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBMC) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBMQ (lc_2H911BBMQ)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBMQ, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBMQ) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBN5 (lc_2H911BBN5)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBN5, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBN5) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBNL (lc_2H911BBNL)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBNL, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBNL) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBPE (lc_2H911BBPE)
	If _BarN2
		_ContN2 = _ContN2 + 1
		= MenuChecarSub_4c(@lc_2H911BBPE, @_ContN2)
		Define Bar _ContN2 Of (lc_2H911BBPE) Prompt '\-'
		_BarN2 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBPF (lc_2H911BBPF)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBPF, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBPF) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBPT (lc_2H911BBPT)
	If _BarN4
		_ContN4 = _ContN4 + 1
		= MenuChecarSub_4c(@lc_2H911BBPT, @_ContN4)
		Define Bar _ContN4 Of (lc_2H911BBPT) Prompt '\-'
		_BarN4 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBR3 (lc_2H911BBR3)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBR3, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBR3) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBR4 (lc_2H911BBR4)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBR4, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBR4) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBRI (lc_2H911BBRI)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBRI, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBRI) Prompt '\-'
		_BarN3 = .F.
	Endif
Return
Procedure MenuDiv_4c_2H911BBRJ (lc_2H911BBRJ)
	If _BarN3
		_ContN3 = _ContN3 + 1
		= MenuChecarSub_4c(@lc_2H911BBRJ, @_ContN3)
		Define Bar _ContN3 Of (lc_2H911BBRJ) Prompt '\-'
		_BarN3 = .F.
	Endif
Return

*==============================================================================
* Rotinas de apoio do menu (equivalentes as do sigmen.prg legado)
*==============================================================================

*-- fChecarSub1 do legado: popup com mais de N itens (36; 26 com tela <= 800 px)
*-- continua num sub-popup aberto pelo item " ... "
FUNCTION MenuChecarSub_4c(par_cPopup, par_nBar)
    LOCAL loc_cPopupAnt
    IF TYPE("_Screen.pnItemMenu1") == "U"
        _Screen.AddProperty("pnItemMenu1", IIF(_Screen.Width > 800, 36, 26))
    ENDIF
    IF MOD(par_nBar, _Screen.pnItemMenu1) == 0
        loc_cPopupAnt = ALLTRIM(par_cPopup)
        par_cPopup    = SYS(2015)
        DEFINE BAR par_nBar OF (loc_cPopupAnt) PROMPT " ... "
        ON BAR par_nBar OF (loc_cPopupAnt) ACTIVATE POPUP (par_cPopup)
        DEFINE POPUP (par_cPopup) MARGIN SHADOW
        par_nBar = 1
    ENDIF
    RETURN .T.
ENDFUNC

*-- Abre a tabela de configuracao do menu como cursor de mesmo nome (o legado
*-- usava a DBF local). So as colunas que o menu le (SigCdOpe tem ~300 colunas,
*-- acima do limite de 255 campos do cursor VFP). Coluna que o banco nao tem entra
*-- com valor neutro: SigCdOpe.opeinatvs/chkmacro/configgers nao existem no
*-- DB_NARDINI nem no schema (o menu legado eh mais novo que o banco).
FUNCTION MenuAbrirTabela_4c(par_cTabela)
    LOCAL loc_cSQL, loc_cOrdem, loc_cIndice, loc_cTag, loc_cCols, loc_lOk
    DO CASE
        CASE UPPER(par_cTabela) == "SIGCDOPE"
            loc_cCols   = MenuColuna_4c(par_cTabela, "menus", "CAST('' AS char(10))") + ;
                          MenuColuna_4c(par_cTabela, "submenus", "CAST('' AS char(30))") + ;
                          MenuColuna_4c(par_cTabela, "ndopes", "CAST(0 AS numeric(8,0))") + ;
                          MenuColuna_4c(par_cTabela, "dopes", "CAST('' AS char(20))") + ;
                          MenuColuna_4c(par_cTabela, "emplancs", "CAST('' AS char(3))") + ;
                          MenuColuna_4c(par_cTabela, "opeinatvs", "CAST(0 AS numeric(1,0))") + ;
                          MenuColuna_4c(par_cTabela, "chkmacro", "CAST(0 AS numeric(1,0))") + ;
                          MenuColuna_4c(par_cTabela, "configgers", "CAST('' AS varchar(250))")
            loc_cOrdem  = "menus, submenus, dopes"
            loc_cIndice = "menus + submenus"
            loc_cTag    = "submenus"
        CASE UPPER(par_cTabela) == "SIGOPOPE"
            loc_cCols   = MenuColuna_4c(par_cTabela, "ndopes", "CAST(0 AS numeric(8,0))") + ;
                          MenuColuna_4c(par_cTabela, "dopes", "CAST('' AS char(20))")
            loc_cOrdem  = "dopes"
            loc_cIndice = "dopes"
            loc_cTag    = "dopes"
        CASE UPPER(par_cTabela) == "SIGCDOPD"
            loc_cCols   = MenuColuna_4c(par_cTabela, "menus", "CAST(0 AS numeric(1,0))") + ;
                          MenuColuna_4c(par_cTabela, "emplancs", "CAST('' AS char(3))") + ;
                          MenuColuna_4c(par_cTabela, "ndopps", "CAST(0 AS numeric(8,0))") + ;
                          MenuColuna_4c(par_cTabela, "dopps", "CAST('' AS char(20))") + ;
                          MenuColuna_4c(par_cTabela, "ordes", "CAST(0 AS numeric(8,0))")
            loc_cOrdem  = "ordes"
            loc_cIndice = "ordes"
            loc_cTag    = "Ordes"
        OTHERWISE
            loc_cCols   = MenuColuna_4c(par_cTabela, "emplancs", "CAST('' AS char(3))") + ;
                          MenuColuna_4c(par_cTabela, "tits", "CAST('' AS char(30))")
            loc_cOrdem  = "tits"
            loc_cIndice = "tits"
            loc_cTag    = "TITS"
    ENDCASE
    loc_cSQL = "SELECT " + SUBSTR(loc_cCols, 3) + " FROM " + par_cTabela + " ORDER BY " + loc_cOrdem
    loc_lOk  = (SQLEXEC(gnConnHandle, loc_cSQL, par_cTabela) > 0)
    IF !loc_lOk
        *-- sem a tabela o menu dinamico fica vazio, como um cadastro sem linhas
        CREATE CURSOR (par_cTabela) (menus C(10), submenus C(30), opeinatvs N(1), chkmacro N(1), ;
            configgers C(250), ndopes N(8), dopes C(20), emplancs C(3), ndopps N(8), dopps C(20), ;
            ordes N(8), tits C(30))
    ENDIF
    SELECT (par_cTabela)
    INDEX ON &loc_cIndice TAG &loc_cTag
    GO TOP
    RETURN loc_lOk
ENDFUNC

*-- ", coluna" quando existe na tabela; ", <valor neutro> AS coluna" quando nao
FUNCTION MenuColuna_4c(par_cTabela, par_cColuna, par_cNeutro)
    LOCAL loc_cRet
    loc_cRet = ", " + par_cNeutro + " AS " + par_cColuna
    IF SQLEXEC(gnConnHandle, "SELECT COL_LENGTH(" + EscaparSQL(par_cTabela) + ", " + EscaparSQL(par_cColuna) + ") AS tam", ;
            "cursor_4c_ColMenu") > 0
        IF !ISNULL(cursor_4c_ColMenu.tam)
            loc_cRet = ", " + par_cColuna
        ENDIF
        USE IN cursor_4c_ColMenu
    ENDIF
    RETURN loc_cRet
ENDFUNC

*-- goSistema.CEPS do legado (base de CEP configurada - conexao 'cep', regra #27):
*-- o sistema novo consulta CEP na base principal, entao o item fica disponivel
FUNCTION MenuTemCeps_4c()
    RETURN .T.
ENDFUNC

*-- SigCdEmp.Comiss do legado (cursor aberto no login) da empresa corrente
FUNCTION MenuEmpComiss_4c()
    LOCAL loc_nComiss
    loc_nComiss = 0
    IF SQLEXEC(gnConnHandle, "SELECT comiss FROM SigCdEmp WHERE cemps = " + ;
            EscaparSQL(go_4c_Sistema.cCodEmpresa), "cursor_4c_EmpMenu") > 0
        IF !EOF("cursor_4c_EmpMenu")
            loc_nComiss = NVL(cursor_4c_EmpMenu.comiss, 0)
        ENDIF
        USE IN cursor_4c_EmpMenu
    ENDIF
    RETURN loc_nComiss
ENDFUNC
*-- fChecaQtEmp do legado: "Muda Empresa" so com mais de uma empresa cadastrada
FUNCTION MenuChecaQtEmp_4c()
    LOCAL loc_lMais
    loc_lMais = .F.
    IF SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS n FROM SigCdEmp", "cursor_4c_QtEmp") > 0
        loc_lMais = (cursor_4c_QtEmp.n > 1)
        USE IN cursor_4c_QtEmp
    ENDIF
    RETURN loc_lMais
ENDFUNC

*-- fChecaIndSer do legado nao veio no acervo; mesmo criterio do fChecaAcesso
*-- do projeto (libera) para o item "Gerar Industrializacao (S)" aparecer
FUNCTION MenuChecaIndSer_4c()
    RETURN .T.
ENDFUNC

*-- fModMov: DO FORM SigMvExp WITH _dope,'E',.F.,.F.,.F.,.F.,_Mcr
PROCEDURE MenuModMov_4c(par_cDope, par_lMacro)
    PUBLIC _dope
    _dope = par_cDope
    MenuCriarClasse_4c("FormSigMvExp", 7, 7, par_cDope, "E", .F., .F., .F., .F., par_lMacro)
ENDPROC

*-- fModProd: DO FORM SigMvPdt WITH _dopp
PROCEDURE MenuModProd_4c(par_cDopp)
    PUBLIC _dopp
    _dopp = par_cDopp
    MenuCriarClasse_4c("FormSigMvPdt", 5, 1, par_cDopp)
ENDPROC

*-- fModTit: DO FORM SigPgTit WITH _dopT
PROCEDURE MenuModTit_4c(par_cDopt)
    PUBLIC _dopt
    _dopt = par_cDopt
    MenuCriarClasse_4c("Formsigpgtit", 6, 1, par_cDopt)
ENDPROC

*-- fModCad: DO FORM SigCdDrs WITH _gcade
PROCEDURE MenuModCad_4c(par_cGcad)
    PUBLIC _gcade
    _gcade = par_cGcad
    MenuCriarClasse_4c("FormDrs", 1, 1, par_cGcad)
ENDPROC

PROCEDURE MenuTelaNaoMigrada_4c(par_cTela)
    MsgAviso("Tela " + par_cTela + " ainda n" + CHR(227) + "o migrada.", "Menu")
ENDPROC

*-- Executa um Abrir* do menu repassando so os argumentos que ele aceita
PROCEDURE MenuExecutar_4c(par_cProc, par_nMax, par_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
    LOCAL loc_nN
    loc_nN = MIN(par_nMax, par_nArgs)
    *-- Carga sob demanda: cada Abrir* chama GarantirClasse("FormX") por conta
    *-- propria (automation\GarantirClasseNoMenu.ps1 garante isso).
    DO CASE
        CASE loc_nN = 0
            DO (par_cProc)
        CASE loc_nN = 1
            DO (par_cProc) WITH par_p1
        CASE loc_nN = 2
            DO (par_cProc) WITH par_p1, par_p2
        CASE loc_nN = 3
            DO (par_cProc) WITH par_p1, par_p2, par_p3
        CASE loc_nN = 4
            DO (par_cProc) WITH par_p1, par_p2, par_p3, par_p4
        CASE loc_nN = 5
            DO (par_cProc) WITH par_p1, par_p2, par_p3, par_p4, par_p5
        CASE loc_nN = 6
            DO (par_cProc) WITH par_p1, par_p2, par_p3, par_p4, par_p5, par_p6
        OTHERWISE
            DO (par_cProc) WITH par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7
    ENDCASE
ENDPROC

*-- Abridor generico: CREATEOBJECT no TRY, Show FORA do TRY (regra #29)
PROCEDURE MenuCriarClasse_4c(par_cClasse, par_nMax, par_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
    LOCAL loc_oForm, loc_oErro, loc_nN
    loc_oForm = .NULL.
    loc_nN    = MIN(par_nMax, par_nArgs)
    *-- Carga sob demanda do C:\4c (utils\garantirclasse.prg) - a classe vem em
    *-- VARIAVEL, entao o indice nao resolve sozinho (CLAUDE.md, config.prg).
    GarantirClasse(par_cClasse)
    TRY
        DO CASE
            CASE loc_nN = 0
                loc_oForm = CREATEOBJECT(par_cClasse)
            CASE loc_nN = 1
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1)
            CASE loc_nN = 2
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1, par_p2)
            CASE loc_nN = 3
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1, par_p2, par_p3)
            CASE loc_nN = 4
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1, par_p2, par_p3, par_p4)
            CASE loc_nN = 5
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1, par_p2, par_p3, par_p4, par_p5)
            CASE loc_nN = 6
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6)
            OTHERWISE
                loc_oForm = CREATEOBJECT(par_cClasse, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        ENDCASE
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar " + par_cClasse + CHR(13) + "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
            loc_oForm = .NULL.
        ENDIF
    CATCH TO loc_oErro
        MostrarErro("Erro ao abrir " + par_cClasse + ":" + CHR(13) + CHR(13) + ;
            "Erro: " + loc_oErro.Message + CHR(13) + ;
            "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
            "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        loc_oForm = .NULL.
    ENDTRY
    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()
    ENDIF
ENDPROC

*-- DO FORM <tela> do legado: abre a tela migrada (Abrir* existente ou classe)
*-- ou avisa que ainda nao foi migrada. Gerado a partir da LISTA_TELAS.
PROCEDURE MenuAbrirTela_4c(par_cTela, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
    LOCAL loc_cTela, loc_nArgs
    loc_cTela = UPPER(ALLTRIM(par_cTela))
    loc_nArgs = PCOUNT() - 1
    DO CASE
        CASE loc_cTela == "SIGACCCR"
            MenuCriarClasse_4c("FormSigAcCcr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGACGCT"
            MenuExecutar_4c("AbrirFormSigAcCcr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGACGRP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGACIMP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGACPRO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGALTDT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGATACS"
            MenuCriarClasse_4c("formsigatacs", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGATAOP"
            MenuExecutar_4c("AbrirFormSigAtAop", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGATCEP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGATCLA"
            MenuExecutar_4c("AbrirFormSigAtCla", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGATCRP"
            MenuCriarClasse_4c("Formsigatcrp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGATCRT"
            MenuCriarClasse_4c("formsigatcrt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGATSAC"
            MenuExecutar_4c("AbrirFormsigatsac", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGBLCTA"
            MenuCriarClasse_4c("FormSIGBLCTA", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCADCB"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGCARCC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGCDACE"
            MenuExecutar_4c("AbrirFormACE", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDACG"
            MenuExecutar_4c("AbrirFormacg", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDACJ"
            MenuExecutar_4c("AbrirFormACJ", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDACU"
            MenuExecutar_4c("AbrirFormacu", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDALI"
            MenuExecutar_4c("AbrirFormAli", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDARV"
            MenuExecutar_4c("AbrirFormARV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDBAL"
            MenuExecutar_4c("AbrirFormBAL", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDBCC"
            MenuExecutar_4c("AbrirFormBCC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDBCH"
            MenuExecutar_4c("AbrirFormBch", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCAD"
            MenuExecutar_4c("AbrirFormCAD", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCAF"
            MenuExecutar_4c("AbrirFormCAF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCAR"
            MenuExecutar_4c("AbrirFormCargo", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCAT"
            MenuExecutar_4c("AbrirFormCat", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCCJ"
            MenuExecutar_4c("AbrirFormCCJ", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCCO"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormCco", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormCco", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDCCR"
            MenuExecutar_4c("AbrirFormccr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCEC"
            MenuExecutar_4c("AbrirFormCec", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCEG"
            MenuExecutar_4c("AbrirFormCeg", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCEP"
            MenuExecutar_4c("AbrirFormCEP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCES"
            MenuExecutar_4c("AbrirFormCES", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCFB"
            MenuExecutar_4c("AbrirFormCfb", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCFI"
            MenuExecutar_4c("AbrirFormcfi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCFO"
            MenuExecutar_4c("AbrirFormcfo", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCHE"
            MenuExecutar_4c("AbrirFormche", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCHM"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormCHM", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormCHM", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDCLA"
            MenuExecutar_4c("AbrirFormCla", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCLF"
            MenuExecutar_4c("AbrirFormClf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCNF"
            MenuExecutar_4c("AbrirFormCNF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCNL"
            MenuExecutar_4c("AbrirFormcnl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCNQ"
            MenuExecutar_4c("AbrirFormCNQ", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCOC"
            MenuExecutar_4c("AbrirFormCOC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCOL"
            MenuExecutar_4c("AbrirFormCol", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCOM"
            MenuExecutar_4c("AbrirFormCOM", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCOR"
            MenuExecutar_4c("AbrirFormCor", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCRC"
            MenuExecutar_4c("AbrirFormCRC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCRP"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormcrp", 0, 0)
            ELSE
                MenuCriarClasse_4c("Formcrp", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDCRT"
            MenuExecutar_4c("AbrirFormCrt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCSI"
            MenuExecutar_4c("AbrirFormCsi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCST"
            MenuExecutar_4c("AbrirFormCst", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCTA"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormCTA", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormCTA", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDCTG"
            MenuExecutar_4c("AbrirFormCtg", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCVE"
            MenuExecutar_4c("AbrirFormCVE", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCVI"
            MenuExecutar_4c("AbrirFormCVI", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDES"
            MenuExecutar_4c("AbrirFormDES", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDIC"
            MenuExecutar_4c("AbrirFormDIC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDMO"
            MenuExecutar_4c("AbrirFormDmo", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDPI"
            MenuExecutar_4c("AbrirFormDpi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDPT"
            MenuExecutar_4c("AbrirFormDepartamento", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDSP"
            MenuExecutar_4c("AbrirFormDsp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDUP"
            MenuExecutar_4c("AbrirFormDup", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEMB"
            MenuExecutar_4c("AbrirFormEmb", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEMN"
            MenuExecutar_4c("AbrirFormEmn", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEMP"
            MenuExecutar_4c("AbrirFormemp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDENR"
            MenuExecutar_4c("AbrirFormENR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEPD"
            MenuExecutar_4c("AbrirFormepd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDESP"
            MenuExecutar_4c("AbrirFormEsp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEVE"
            MenuExecutar_4c("AbrirFormEVE", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEVT"
            MenuExecutar_4c("AbrirFormEvt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFAP"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormFap", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormFap", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDFBI"
            MenuExecutar_4c("AbrirFormFBI", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFCT"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormFct", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormFct", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDFEA"
            MenuExecutar_4c("AbrirFormFea", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFER"
            MenuCriarClasse_4c("FormFer", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFIS"
            MenuCriarClasse_4c("FormFis", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFNF"
            MenuExecutar_4c("AbrirFormFNF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFNL"
            MenuExecutar_4c("AbrirFormfnl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFOR"
            MenuExecutar_4c("AbrirFormFornecedor", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPG"
            MenuExecutar_4c("AbrirFormFpg", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPR"
            MenuExecutar_4c("AbrirFormFpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFRE"
            MenuExecutar_4c("AbrirFormFre", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFTF"
            MenuExecutar_4c("AbrirFormFTF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFTI"
            MenuExecutar_4c("AbrirFormFti", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFUN"
            MenuExecutar_4c("AbrirFormFUN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGEM"
            MenuExecutar_4c("AbrirFormgem", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGPD"
            MenuExecutar_4c("AbrirFormgpd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGPE"
            MenuExecutar_4c("AbrirFormGpe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGPR"
            MenuExecutar_4c("AbrirFormgpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDIBP"
            MenuCriarClasse_4c("FormIBP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDICM"
            MenuExecutar_4c("AbrirFormICM", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDICN"
            MenuExecutar_4c("AbrirFormICN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDICO"
            MenuExecutar_4c("AbrirFormICO", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDICT"
            MenuExecutar_4c("AbrirFormIct", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDIMP"
            MenuExecutar_4c("AbrirFormImp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDINF"
            MenuExecutar_4c("AbrirFormInf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDINT"
            MenuExecutar_4c("AbrirFormint", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDJRN"
            MenuExecutar_4c("AbrirFormJrn", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDLCH"
            MenuExecutar_4c("AbrirFormlch", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDLIN"
            MenuExecutar_4c("AbrirFormLin", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDLOC"
            MenuExecutar_4c("AbrirFormLOC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDLPR"
            MenuExecutar_4c("AbrirFormLpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMDA"
            MenuExecutar_4c("AbrirFormMda", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMOE"
            MenuExecutar_4c("AbrirFormMoe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMPD"
            MenuExecutar_4c("AbrirFormMPD", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMPL"
            MenuExecutar_4c("AbrirFormMPL", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMPP"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormmpp", 0, 0)
            ELSE
                MenuCriarClasse_4c("Formmpp", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDMRC"
            MenuExecutar_4c("AbrirFormMrc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMTP"
            MenuExecutar_4c("AbrirFormMtp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMTT"
            MenuExecutar_4c("AbrirFormMtt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMTV"
            MenuExecutar_4c("AbrirFormMTV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMTZ"
            MenuExecutar_4c("AbrirFormmtz", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMUN"
            MenuExecutar_4c("AbrirFormMun", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDNCF"
            MenuExecutar_4c("AbrirFormNcf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDNFL"
            MenuCriarClasse_4c("FormNfl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOBS"
            MenuExecutar_4c("AbrirFormObs", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOCB"
            MenuExecutar_4c("AbrirFormOcb", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOCC"
            MenuExecutar_4c("AbrirFormOcc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOCO"
            MenuExecutar_4c("AbrirFormOCO", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOET"
            MenuExecutar_4c("AbrirFormOET", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOPD"
            MenuExecutar_4c("AbrirFormOpd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOPE"
            MenuCriarClasse_4c("FormOPE", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOPS"
            MenuExecutar_4c("AbrirFormOps", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOPT"
            MenuExecutar_4c("AbrirFormOpt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDORC"
            MenuExecutar_4c("AbrirFormOrc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDORG"
            MenuExecutar_4c("AbrirFormOrg", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOTI"
            MenuExecutar_4c("AbrirFormOTI", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPAF"
            MenuExecutar_4c("AbrirFormpaf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPAG"
            MenuExecutar_4c("AbrirFormpag", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPAI"
            MenuExecutar_4c("AbrirFormPai", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPAT"
            MenuExecutar_4c("AbrirFormPAT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPCP"
            MenuExecutar_4c("AbrirFormPcp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPEC"
            MenuCriarClasse_4c("FormPec", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPEN"
            MenuCriarClasse_4c("FormPEN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPGR"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormpgr", 0, 0)
            ELSE
                MenuCriarClasse_4c("Formpgr", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDPMC"
            MenuExecutar_4c("AbrirFormPMC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPRC"
            MenuExecutar_4c("AbrirFormprc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPRL"
            MenuExecutar_4c("AbrirFormPrl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPRM"
            MenuExecutar_4c("AbrirFormPrm", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPRO"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormProduto", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormProduto", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDPUB"
            MenuExecutar_4c("AbrirFormPub", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDRAN"
            MenuExecutar_4c("AbrirFormRAN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDRCC"
            MenuExecutar_4c("AbrirFormRcc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDREC"
            MenuExecutar_4c("AbrirFormRec", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDREG"
            MenuExecutar_4c("AbrirFormReg", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDRGR"
            MenuExecutar_4c("AbrirFormrgr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDROM"
            MenuCriarClasse_4c("FormROM", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDROP"
            MenuExecutar_4c("AbrirFormRop", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDRPT"
            MenuExecutar_4c("AbrirFormRPT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDRSS"
            MenuExecutar_4c("AbrirFormRss", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDRST"
            MenuExecutar_4c("AbrirFormrst", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSCL"
            MenuExecutar_4c("AbrirFormScl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSEG"
            MenuExecutar_4c("AbrirFormSEG", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSEN"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGCDSER"
            MenuExecutar_4c("AbrirFormSrv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSET"
            MenuExecutar_4c("AbrirFormSET", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSIT"
            MenuExecutar_4c("AbrirFormSIT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSRE"
            MenuExecutar_4c("AbrirFormSre", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSRV"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormSrvImpostos", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormSRV", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGCDSTO"
            MenuExecutar_4c("AbrirFormSto", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTAM"
            MenuExecutar_4c("AbrirFormTam", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTAN"
            MenuExecutar_4c("AbrirFormTAN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTBV"
            MenuExecutar_4c("AbrirFormTbv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTCL"
            MenuExecutar_4c("AbrirFormTCL", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTFI"
            MenuExecutar_4c("AbrirFormTfi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTGP"
            MenuExecutar_4c("AbrirFormTgp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTME"
            MenuExecutar_4c("AbrirFormTme", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTML"
            MenuExecutar_4c("AbrirFormTml", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTOP"
            MenuCriarClasse_4c("FormTop", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTOT"
            MenuExecutar_4c("AbrirFormTot", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPA"
            MenuExecutar_4c("AbrirFormTpa", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPC"
            MenuExecutar_4c("AbrirFormTpc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPD"
            MenuExecutar_4c("AbrirFormTPD", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPE"
            MenuExecutar_4c("AbrirFormTpe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPT"
            MenuExecutar_4c("AbrirFormTpt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTRA"
            MenuExecutar_4c("AbrirFormtra", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTRI"
            MenuExecutar_4c("AbrirFormTri", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUFD"
            MenuExecutar_4c("AbrirFormUfd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUFS"
            MenuExecutar_4c("AbrirFormUfs", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUNI"
            MenuExecutar_4c("AbrirFormuni", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUPD"
            MenuExecutar_4c("AbrirFormUpd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUSA"
            MenuExecutar_4c("AbrirFormUSA", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUSU"
            MenuExecutar_4c("AbrirFormUsu", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDVCA"
            MenuExecutar_4c("AbrirFormVca", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDVEN"
            MenuExecutar_4c("AbrirFormVEN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDVIS"
            MenuExecutar_4c("AbrirFormVis", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCFMQF"
            MenuExecutar_4c("AbrirFormSIGCFMQF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCNSAL"
            MenuCriarClasse_4c("formsigcnsal", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCNTIT"
            MenuCriarClasse_4c("formsigcntit", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCOMM"
            MenuCriarClasse_4c("formsigcomm", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCOPCP"
            MenuExecutar_4c("AbrirFormSigCoPcp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGDELMV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGDIVCP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGFIC52"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGFICNF"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGFIRLG"
            MenuExecutar_4c("AbrirFormSIGFIRLG", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGFITBB"
            MenuExecutar_4c("AbrirFormSIGFITBB", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIDISC"
            MenuExecutar_4c("AbrirFormSigIdIsc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIDISP"
            MenuExecutar_4c("AbrirFormSigIdIsp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIDISR"
            MenuExecutar_4c("AbrirFormSigIdIsr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIDISV"
            MenuCriarClasse_4c("formsigidisv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIDRPR"
            MenuCriarClasse_4c("formsigidrpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIDVFN"
            MenuExecutar_4c("AbrirFormSigIdVfn", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGIMEVE"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGIMPFU"
            MenuCriarClasse_4c("formsigimpfu", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGLCNV1"
            MenuCriarClasse_4c("formsiglcnv1", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGLCNV2"
            MenuExecutar_4c("AbrirFormSigLcNv2", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGLCNV3"
            MenuExecutar_4c("AbrirFormSigLcNv3", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGLCNV4"
            MenuExecutar_4c("AbrirFormSigLcNv4", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGLCPES"
            MenuExecutar_4c("AbrirFormSigLcPes", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMDEMP"
            MenuExecutar_4c("AbrirFormSigmdemp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMDETQ"
            MenuExecutar_4c("AbrirFormSIGMDETQ", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMDMLL"
            MenuExecutar_4c("AbrirFormsigmdmll", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMDSEN"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGMDSTS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGMDVLR"
            MenuExecutar_4c("AbrirFormSIGMDVLR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMDVND"
            MenuExecutar_4c("AbrirFormSIGMDVND", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMEFIS"
            MenuExecutar_4c("AbrirFormsigmefis", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMKTCL"
            MenuExecutar_4c("AbrirFormsigmktcl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMLMLM"
            MenuExecutar_4c("AbrirFormsigmlmlm", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVCCR"
            MenuExecutar_4c("AbrirFormsigmvccr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVCMV"
            MenuExecutar_4c("AbrirFormSIGMVCMV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVCOT"
            MenuExecutar_4c("AbrirFormsigmvcot", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVDIS"
            MenuExecutar_4c("AbrirFormsigmvdis", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVMVT"
            MenuExecutar_4c("AbrirFormSIGMVMVT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGNFCCT"
            MenuExecutar_4c("AbrirFormSigNfcCt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPBCB"
            MenuCriarClasse_4c("FormSigOpBcb", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPBLO"
            MenuCriarClasse_4c("FormSigOpBlo", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCAC"
            MenuCriarClasse_4c("FormSigOpCac", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCAU"
            MenuCriarClasse_4c("FormSIGOPCAU", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCBL"
            MenuCriarClasse_4c("FormSigOpCbl", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCCL"
            MenuCriarClasse_4c("FormSigOpCcl", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCFA"
            MenuCriarClasse_4c("FormSigOpCfa", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCFE"
            MenuCriarClasse_4c("FormSIGOPCFE", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCGB"
            MenuCriarClasse_4c("Formsigopcgb", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCGC"
            MenuCriarClasse_4c("Formsigopcgc", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCGF"
            MenuCriarClasse_4c("FormSIGOPCGF", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCGP"
            MenuCriarClasse_4c("Formsigopcgp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPCGR"
            MenuCriarClasse_4c("FormSigOpCgr", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCGV"
            MenuCriarClasse_4c("Formsigopcgv", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCHI"
            MenuCriarClasse_4c("FormSigOpChi", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCLG"
            MenuCriarClasse_4c("Formsigopclg", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPCPE"
            MenuCriarClasse_4c("FormSIGOPCPE", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPDIV"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormsigopdivDivisao", 0, 0)
            ELSE
                MenuCriarClasse_4c("Formsigopdiv", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGOPDMP"
            MenuCriarClasse_4c("FormSigOpDmp", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPENC"
            MenuCriarClasse_4c("FormSigOpEnc", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPHIS"
            MenuCriarClasse_4c("FormSigOpHis", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPIMG"
            MenuCriarClasse_4c("FormSigOpImg", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPIND"
            MenuCriarClasse_4c("Formsigopind", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPLIN"
            MenuCriarClasse_4c("Formsigoplin", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPMET"
            MenuCriarClasse_4c("FormSigOpMet", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPNCH"
            MenuCriarClasse_4c("FormSigOpNch", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPNOP"
            MenuCriarClasse_4c("FormSIGOPNOP", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (12/11)
        CASE loc_cTela == "SIGOPPCK"
            MenuCriarClasse_4c("FormSigOpPck", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (23/11)
        CASE loc_cTela == "SIGOPPOP"
            MenuCriarClasse_4c("Formsigoppop", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (23/11)
        CASE loc_cTela == "SIGOPRBT"
            MenuCriarClasse_4c("Formsigoprbt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && tela do Rogerio (23/11)
        CASE loc_cTela == "SIGOPVDA"
            MenuExecutar_4c("AbrirFormSigOpVda", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPVDI"
            MenuExecutar_4c("AbrirFormSigOpVdi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPVDR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGPARAM"
            MenuCriarClasse_4c("Formsigparam", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDACO"
            MenuCriarClasse_4c("FormSigPdAco", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMFA"
            MenuCriarClasse_4c("FormSigPdMfa", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMPF"
            MenuExecutar_4c("AbrirFormSigPdMpf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPGCNB"
            MenuExecutar_4c("AbrirFormSIGPGCNB", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRAOP"
            MenuExecutar_4c("AbrirFormSigPrAop", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRAPR"
            MenuExecutar_4c("AbrirFormSigPrApr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCCC"
            MenuExecutar_4c("AbrirFormSigPrCcc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCCP"
            MenuExecutar_4c("AbrirFormSigPrCcp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCFN"
            MenuExecutar_4c("AbrirFormSigPrCfn", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCHR"
            MenuExecutar_4c("AbrirFormSigPrChr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCNB"
            MenuExecutar_4c("AbrirFormSIGPRCNB", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCTR"
            MenuExecutar_4c("AbrirFormSigPrCtr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRDIS"
            MenuExecutar_4c("Abrirformsigprdis", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRDSC"
            MenuExecutar_4c("AbrirFormSigPrDsc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRENV"
            MenuExecutar_4c("Abrirformsigprenv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRES1"
            MenuExecutar_4c("AbrirFormSigPrEs1", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPREST"
            MenuExecutar_4c("AbrirFormSIGPREST", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRETQ"
            MenuExecutar_4c("AbrirFormSigPrEtq", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRFEM"
            MenuExecutar_4c("AbrirFormSigPrFem", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGF1"
            MenuExecutar_4c("AbrirFormSigPrGf1", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGLO"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormSigPrGlo", 0, 0)
            ELSE
                MenuCriarClasse_4c("FormSigPrGlo", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGPRGMI"
            MenuExecutar_4c("AbrirFormSigPrGmi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRICT"
            MenuExecutar_4c("AbrirFormSigPrIct", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRILA"
            MenuExecutar_4c("AbrirFormsigprila", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRIMA"
            MenuExecutar_4c("AbrirFormsigprima", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRIMP"
            MenuExecutar_4c("AbrirFormSIGPRIMP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRINT"
            MenuExecutar_4c("AbrirFormSIGPRINT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRITB"
            MenuExecutar_4c("AbrirFormSigPrItb", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRLNC"
            MenuExecutar_4c("AbrirFormSIGPRLNC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRMDC"
            MenuExecutar_4c("AbrirFormSigPrMdc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRMDP"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormsigprmdp", 0, 0)
            ELSE
                MenuCriarClasse_4c("Formsigprmdp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGPRMEI"
            MenuExecutar_4c("AbrirFormSIGPRMEI", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRMLU"
            MenuExecutar_4c("AbrirFormSigPrMlu", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRNFE"
            MenuExecutar_4c("AbrirFormsigprnfe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRNSE"
            MenuExecutar_4c("AbrirFormSIGPRNSE", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRPPC"
            MenuExecutar_4c("AbrirFormSigPrPpc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRPRE"
            MenuExecutar_4c("AbrirFormsigprpre", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRRCU"
            MenuExecutar_4c("AbrirFormsigprrcu", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRRET"
            MenuExecutar_4c("AbrirFormSigPrRet", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRRSA"
            MenuCriarClasse_4c("FormSigPrRsa", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRRSS"
            MenuExecutar_4c("AbrirFormSigPrRss", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSDD"
            MenuCriarClasse_4c("FormSigPrSdd", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSEN"
            MenuExecutar_4c("AbrirFormsigprsen", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSND"
            MenuCriarClasse_4c("FormSigPrSnd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRVTX"
            MenuExecutar_4c("AbrirFormSIGPRVTX", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRCVDA"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREAAC"
            MenuExecutar_4c("AbrirFormSigReAac", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREADS"
            MenuExecutar_4c("AbrirFormSIGREADS", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREAEG"
            MenuExecutar_4c("AbrirFormSIGREAEG", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREAGV"
            MenuExecutar_4c("AbrirFormSIGREAGV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREAIV"
            MenuExecutar_4c("AbrirFormSigReAiv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREANI"
            MenuExecutar_4c("AbrirFormsigreani", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREANR"
            MenuExecutar_4c("AbrirFormsigreanr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREAPP"
            MenuExecutar_4c("AbrirFormsigreapp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREAPR"
            MenuExecutar_4c("AbrirFormSIGREAPR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREATM"
            MenuExecutar_4c("AbrirFormSigReAtm", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREATO"
            MenuExecutar_4c("AbrirFormsigreato", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREAUP"
            MenuExecutar_4c("AbrirFormSIGREAUP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREBAL"
            MenuExecutar_4c("AbrirFormsigrebal", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREBCT"
            MenuCriarClasse_4c("Formsigrebct", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && ligada 12/11
        CASE loc_cTela == "SIGREBNC"
            MenuCriarClasse_4c("Formsigrebnc", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)   && ligada 12/11
        CASE loc_cTela == "SIGRECAD"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRECAT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRECBH"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRECCA"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRECCH"
            MenuExecutar_4c("AbrirFormsigrecch", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECHE"
            MenuExecutar_4c("AbrirFormsigreche", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECHP"
            MenuExecutar_4c("AbrirFormsigrechp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECMC"
            MenuExecutar_4c("AbrirFormsigrecmc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECMM"
            MenuExecutar_4c("AbrirFormsigrecmm", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECMP"
            MenuExecutar_4c("AbrirFormSigReCmp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECMV"
            MenuExecutar_4c("AbrirFormSIGRECMV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECND"
            MenuExecutar_4c("AbrirFormSIGRECND", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECNT"
            MenuExecutar_4c("AbrirFormsigrecnt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECOG"
            MenuExecutar_4c("AbrirFormsigrecog", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECOM"
            MenuExecutar_4c("AbrirFormsigrecom", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECOP"
            MenuExecutar_4c("AbrirFormsigrecop", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECOR"
            MenuExecutar_4c("AbrirFormsigrecor", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECPE"
            MenuExecutar_4c("AbrirFormsigrecpe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECPM"
            MenuExecutar_4c("AbrirFormSIGRECPM", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECPR"
            MenuExecutar_4c("AbrirFormsigrecpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECRP"
            MenuExecutar_4c("AbrirFormsigrecrp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECRT"
            MenuExecutar_4c("AbrirFormsigrecrt", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECSM"
            MenuExecutar_4c("AbrirFormsigrecsm", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECSP"
            MenuCriarClasse_4c("FormSigReCsp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECTC"
            MenuExecutar_4c("AbrirFormsigrectc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECTL"
            MenuCriarClasse_4c("FormSIGRECTL", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECTP"
            MenuExecutar_4c("AbrirFormSIGRECTP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDDP"
            MenuExecutar_4c("AbrirFormSigReDdp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDES"
            MenuExecutar_4c("AbrirFormSIGREDES", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDIR"
            MenuCriarClasse_4c("FormSIGREDIR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDOC"
            MenuExecutar_4c("AbrirFormsigredoc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDPD"
            MenuExecutar_4c("AbrirFormSigReDpD", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDTV"
            IF loc_nArgs = 0
                MenuExecutar_4c("AbrirFormsigredtv", 0, 0)
            ELSE
                MenuCriarClasse_4c("Formsigredtv", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
            ENDIF
        CASE loc_cTela == "SIGREEGG"
            MenuExecutar_4c("AbrirFormSIGREEGG", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEGP"
            MenuExecutar_4c("AbrirFormsigreegp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEQE"
            MenuExecutar_4c("AbrirFormsigreeqe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEQR"
            MenuExecutar_4c("AbrirFormSIGREEQR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREESP"
            MenuExecutar_4c("AbrirFormSigReEsp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREETL"
            MenuExecutar_4c("AbrirFormSigReEtl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEUN"
            MenuExecutar_4c("AbrirFormSIGREEUN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEVD"
            MenuExecutar_4c("AbrirFormSigReEvd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEVV"
            MenuCriarClasse_4c("FormSIGREEVV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFC1"
            MenuCriarClasse_4c("Formsigrefc1", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFCD"
            MenuExecutar_4c("AbrirFormsigrefcd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFCX"
            MenuExecutar_4c("AbrirFormsigrefcx", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFEC"
            MenuExecutar_4c("AbrirFormsigrefec", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFFI"
            MenuExecutar_4c("AbrirFormsigreffi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFFN"
            MenuExecutar_4c("AbrirFormsigreffn", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFUN"
            MenuExecutar_4c("AbrirFormSIGREFUN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFXV"
            MenuExecutar_4c("AbrirFormSIGREFXV", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREGDP"
            MenuExecutar_4c("AbrirFormSIGREGDP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREGLI"
            MenuExecutar_4c("AbrirFormsigregli", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREGNF"
            MenuExecutar_4c("AbrirFormsigregnf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREHBR"
            MenuExecutar_4c("AbrirFormsigrehbr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREHCP"
            MenuExecutar_4c("AbrirFormSIGREHCP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREHEV"
            MenuExecutar_4c("AbrirFormSigReHev", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREHPE"
            MenuExecutar_4c("AbrirFormSIGREHPE", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREHPR"
            MenuExecutar_4c("AbrirFormsigrehpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREHTC"
            MenuExecutar_4c("AbrirFormsigrehtc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIDC"
            MenuExecutar_4c("AbrirFormSIGREIDC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIFP"
            MenuExecutar_4c("AbrirFormSigReIfp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIFV"
            MenuCriarClasse_4c("FormSigReIfv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIMP"
            MenuExecutar_4c("AbrirFormsigreimp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREINV"
            MenuExecutar_4c("AbrirFormSigReInv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIPE"
            MenuExecutar_4c("AbrirFormsigreipe", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIPR"
            MenuExecutar_4c("AbrirFormSigReIpr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIPS"
            MenuExecutar_4c("AbrirFormSIGREIPS", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRELCL"
            MenuExecutar_4c("AbrirFormsigrelcl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRELEC"
            MenuExecutar_4c("AbrirFormSigReLec", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRELPF"
            MenuExecutar_4c("AbrirFormsigrelpf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRELPR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRELUC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREM3S"
            MenuExecutar_4c("AbrirFormsigrem3s", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREMCD"
            MenuExecutar_4c("AbrirFormSIGREMCD", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREMCP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMEF"
            MenuCriarClasse_4c("formsigremef", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREMET"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMGR"
            MenuExecutar_4c("AbrirFormSIGREMGR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREMLV"
            MenuCriarClasse_4c("formsigremlv", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREMNF"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMPD"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMPF"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMPR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMPV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMTH"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMVC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMVE"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREMVF"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRENFP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRENLT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREOBS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREOET"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREOEX"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREOPE"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREOPS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREORP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREOSG"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPAT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPBC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPCE"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPCL"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPCN"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPCO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPDS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPEC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPES"
            MenuExecutar_4c("AbrirFormsigrepes", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREPFC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPFS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPGG"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPGR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPHI"
            MenuCriarClasse_4c("formsigrephi", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREPIS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPLC"
            MenuExecutar_4c("AbrirRelPlanoContas", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREPMO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPMP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPMV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPNC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPOB"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPOP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPOT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPPD"
            MenuCriarClasse_4c("formsigreppd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREPPM"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPPO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPPP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPPS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPPT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRD"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRN"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPRV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPSC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPSE"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPSM"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPTO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPTS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPUC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPVM"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREPXS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREQPR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREQPS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREQTM"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREROF"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREROP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRERPF"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRERPT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRERPV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRERSP"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRERST"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRERTB"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRESCT"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRESED"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRETAR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRETFR"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRETOC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRETPS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRETRS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGRETVC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREUTO"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREVCN"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREVIS"
            MenuExecutar_4c("AbrirFormSIGREVIS", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREVPC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREVRC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGREVTO"
            MenuExecutar_4c("AbrirFormsigrevto", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREVTV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGSTATS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGTPSEN"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGTRENV"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGTRREC"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGVERS"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGVTCFG"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGVTEX"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGVTSLD"
            MenuTelaNaoMigrada_4c(loc_cTela)
        CASE loc_cTela == "SIGCDALE"   && menu Testes
            MenuCriarClasse_4c("Formale", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDBLQ"   && menu Testes
            MenuExecutar_4c("AbrirFormBlq", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCCP"   && menu Testes
            MenuExecutar_4c("AbrirFormccp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCLC"   && menu Testes
            MenuExecutar_4c("AbrirFormCLC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCLI"   && menu Testes
            MenuExecutar_4c("AbrirFormCliente", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCMP"   && menu Testes
            MenuExecutar_4c("AbrirFormcmp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCMR"   && menu Testes
            MenuCriarClasse_4c("FormCmr", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDCRF"   && menu Testes
            MenuExecutar_4c("AbrirFormcrf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDDCC"   && menu Testes
            MenuCriarClasse_4c("FormDCC", 3, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEMA"   && menu Testes
            MenuExecutar_4c("AbrirFormema", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDEND"   && menu Testes
            MenuCriarClasse_4c("FormEnd", 6, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFAPF"   && menu Testes
            MenuCriarClasse_4c("FormFAPF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFAPP"   && menu Testes
            MenuCriarClasse_4c("FormFAPP", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFOP"   && menu Testes
            MenuCriarClasse_4c("FormFop", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPB"   && menu Testes
            MenuCriarClasse_4c("FormFpb", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPD"   && menu Testes
            MenuCriarClasse_4c("FormFpd", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPM"   && menu Testes
            MenuCriarClasse_4c("FormFpm", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPN"   && menu Testes
            MenuCriarClasse_4c("FormFpN", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPO"   && menu Testes
            MenuExecutar_4c("AbrirFormFpo", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFPP"   && menu Testes
            MenuCriarClasse_4c("FormFPP", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDFTE"   && menu Testes
            MenuCriarClasse_4c("FormFte", 6, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGCP"   && menu Testes
            MenuCriarClasse_4c("FormGcp", 3, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGPS"   && menu Testes
            MenuCriarClasse_4c("FormGps", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGR1"   && menu Testes
            MenuExecutar_4c("AbrirFormGr1", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDGRP"   && menu Testes
            MenuCriarClasse_4c("FormGrupo", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDHOR"   && menu Testes
            MenuCriarClasse_4c("FormHOR", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDICD"   && menu Testes
            MenuExecutar_4c("AbrirFormICD", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDJUS"   && menu Testes
            MenuExecutar_4c("AbrirFormJUS", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDLCT"   && menu Testes
            MenuExecutar_4c("AbrirFormlct", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDLGR"   && menu Testes
            MenuExecutar_4c("AbrirFormLGR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDMOD"   && menu Testes
            MenuExecutar_4c("AbrirFormmod", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDOCS"   && menu Testes
            MenuExecutar_4c("AbrirFormOCS", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDORL"   && menu Testes
            MenuExecutar_4c("AbrirFormorl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPGB"   && menu Testes
            MenuCriarClasse_4c("FormPgb", 3, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDPZO"   && menu Testes
            MenuCriarClasse_4c("FormPzo", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSED"   && menu Testes
            MenuExecutar_4c("AbrirFormSed", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDSOC"   && menu Testes
            MenuCriarClasse_4c("Formsoc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTBD"   && menu Testes
            MenuCriarClasse_4c("FormTbd", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTBI"   && menu Testes
            MenuExecutar_4c("AbrirFormTBI", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTBO"   && menu Testes
            MenuExecutar_4c("AbrirFormTbO", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPG"   && menu Testes
            MenuExecutar_4c("AbrirFormTPG", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDTPR"   && menu Testes
            MenuExecutar_4c("AbrirFormTPR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGCDUEP"   && menu Testes
            MenuExecutar_4c("AbrirFormUep", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGFIPAF"   && menu Testes
            MenuCriarClasse_4c("Formsigfipaf", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVATE"   && menu Testes
            MenuCriarClasse_4c("FormSigMvAte", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVCAB"   && menu Testes
            MenuExecutar_4c("AbrirFormsigmvcab", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVCHV"   && menu Testes
            MenuCriarClasse_4c("FormSigMvChv", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVCTH"   && menu Testes
            MenuCriarClasse_4c("FormSIGMVCTH", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVDOC"   && menu Testes
            MenuExecutar_4c("AbrirFormSIGMVDOC", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVITN"   && menu Testes
            MenuCriarClasse_4c("Formsigmvitn", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVITS"   && menu Testes
            MenuExecutar_4c("AbrirFormsigmvits", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVMEN"   && menu Testes
            MenuCriarClasse_4c("FormSigMvMen", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVPEN"   && menu Testes
            MenuCriarClasse_4c("Formsigmvpen", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVSBN"   && menu Testes
            MenuCriarClasse_4c("FormSigMvSbn", 5, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVTI2"   && menu Testes
            MenuExecutar_4c("AbrirFormSIGMVTI2", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVTIT"   && menu Testes
            MenuCriarClasse_4c("Formsigmvtit", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVTTA"   && menu Testes
            MenuCriarClasse_4c("FormSigMvTta", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGMVVDE"   && menu Testes
            MenuExecutar_4c("AbrirFormSigMvVde", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDM10"   && menu Testes
            MenuCriarClasse_4c("FormSigPdM10", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDM11"   && menu Testes
            MenuCriarClasse_4c("FormSigPdM11", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDM12"   && menu Testes
            MenuCriarClasse_4c("FormSigPdM12", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDM13"   && menu Testes
            MenuCriarClasse_4c("FormSigPdM13", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDM14"   && menu Testes
            MenuCriarClasse_4c("FormSigPdM14", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMEN"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMen", 3, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP1"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMp1", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP2"   && menu Testes
            MenuCriarClasse_4c("Formsigpdmp2", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP3"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMp3", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP4"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMp4", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP5"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMp5", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP6"   && menu Testes
            MenuCriarClasse_4c("Formsigpdmp6", 5, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP7"   && menu Testes
            MenuExecutar_4c("AbrirFormsigpdmp7", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP8"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMp8", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDMP9"   && menu Testes
            MenuCriarClasse_4c("FormSigPdMp9", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPDPNS"   && menu Testes
            MenuExecutar_4c("AbrirFormSIGPDPNS", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRALE"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRALE", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCAR"   && menu Testes
            MenuCriarClasse_4c("FormSigPrCar", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCIC"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRCIC", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCOM"   && menu Testes
            MenuExecutar_4c("AbrirFormsigprcom", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCOT"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRCOT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCPD"   && menu Testes
            MenuExecutar_4c("AbrirFormsigprcpd", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCPR"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRCPR", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRCTC"   && menu Testes
            MenuExecutar_4c("AbrirFormSigPrCtc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRDFT"   && menu Testes
            MenuCriarClasse_4c("Formsigprdft", 9, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPREMA"   && menu Testes
            MenuExecutar_4c("AbrirFormsigprema", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPREML"   && menu Testes
            MenuCriarClasse_4c("FormSigPrEml", 3, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPREOP"   && menu Testes
            MenuCriarClasse_4c("FormSigPrEop", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRES2"   && menu Testes
            MenuExecutar_4c("AbrirFormsigpres2", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRFTP"   && menu Testes
            MenuExecutar_4c("AbrirFormsigprftp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGF2"   && menu Testes
            MenuCriarClasse_4c("FormSigPrGf2", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGL2"   && menu Testes
            MenuCriarClasse_4c("FormSigPrGl2", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGLOT"   && menu Testes
            MenuExecutar_4c("AbrirFormSigPrGloT", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGLP"   && menu Testes
            MenuCriarClasse_4c("FormSigPrGlp", 6, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGLX"   && menu Testes
            MenuExecutar_4c("AbrirFormSigPrGlx", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRGST"   && menu Testes
            MenuCriarClasse_4c("FormSigPrGst", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRHPR"   && menu Testes
            MenuCriarClasse_4c("FormSigPrHpr", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRIBB"   && menu Testes
            MenuExecutar_4c("AbrirFormSigPrIbb", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRIBL"   && menu Testes
            MenuExecutar_4c("AbrirFormSIGPRIBL", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRICO"   && menu Testes
            MenuExecutar_4c("AbrirFormsigprico", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRIFF"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRIFF", 6, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRINS"   && menu Testes
            MenuCriarClasse_4c("FormSigPrIns", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRITE"   && menu Testes
            MenuCriarClasse_4c("Formsigprite", 5, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPROEF"   && menu Testes
            MenuExecutar_4c("AbrirFormsigproef", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPROER"   && menu Testes
            MenuCriarClasse_4c("Formsigproer", 8, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRPCP"   && menu Testes
            MenuExecutar_4c("AbrirFormSigPrPcp", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRPDF"   && menu Testes
            MenuCriarClasse_4c("Formsigprpdf", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRPPP"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRPPP", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRPRO"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRPRO", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSCN"   && menu Testes
            MenuCriarClasse_4c("FormSigPrScn", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSER"   && menu Testes
            MenuCriarClasse_4c("FormSigPrSer", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSLP"   && menu Testes
            MenuCriarClasse_4c("FormSigPrSlp", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRSTF"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRSTF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRTAM"   && menu Testes
            MenuCriarClasse_4c("Formsigprtam", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRTAR"   && menu Testes
            MenuCriarClasse_4c("FormSigPrTar", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRTEF"   && menu Testes
            MenuCriarClasse_4c("Formsigprtef", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRTFH"   && menu Testes
            MenuCriarClasse_4c("FormSIGPRTFH", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGPRTRF"   && menu Testes
            MenuExecutar_4c("AbrirFormSIGPRTRF", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECGC"   && menu Testes
            MenuExecutar_4c("AbrirFormSigReCgc", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECGP"   && menu Testes
            MenuExecutar_4c("AbrirFormsigrecgp", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECGR"   && menu Testes
            MenuCriarClasse_4c("Formsigrecgr", 3, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECMG"   && menu Testes
            MenuCriarClasse_4c("FormSigReCmg", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGRECRF"   && menu Testes
            MenuExecutar_4c("AbrirFormsigrecrf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDCO"   && menu Testes
            MenuCriarClasse_4c("Formsigredco", 9, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDCT"   && menu Testes
            MenuCriarClasse_4c("FormSigReDct", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDCU"   && menu Testes
            MenuCriarClasse_4c("Formsigredcu", 9, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREDIF"   && menu Testes
            MenuExecutar_4c("AbrirFormSigReDif", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREECH"   && menu Testes
            MenuCriarClasse_4c("FormSigReEch", 5, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREEQT"   && menu Testes
            MenuCriarClasse_4c("FormSigReEqT", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREETP"   && menu Testes
            MenuCriarClasse_4c("FormSigReEtp", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFC2"   && menu Testes
            MenuExecutar_4c("AbrirFormsigrefc2", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREFTP"   && menu Testes
            MenuCriarClasse_4c("FormSigReFtp", 2, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREGLA"   && menu Testes
            MenuCriarClasse_4c("FormSigReGla", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIDT"   && menu Testes
            MenuExecutar_4c("AbrirFormSigReIdt", 5, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIFX"   && menu Testes
            MenuExecutar_4c("AbrirFormsigreifx", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIIV"   && menu Testes
            MenuExecutar_4c("AbrirFormSigReIiv", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIMC"   && menu Testes
            MenuExecutar_4c("AbrirFormsigreimc", 7, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREINF"   && menu Testes
            MenuExecutar_4c("AbrirFormSigReInf", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREINR"   && menu Testes
            MenuExecutar_4c("AbrirFormsigreinr", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIPC"   && menu Testes
            MenuCriarClasse_4c("FormSigReIpc", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREIR1"   && menu Testes
            MenuExecutar_4c("AbrirFormSigReIr1", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREJOB"   && menu Testes
            MenuCriarClasse_4c("FormSigReJob", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGREJUR"   && menu Testes
            MenuCriarClasse_4c("FormSigReJur", 1, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGTOSEN"   && menu Testes
            MenuCriarClasse_4c("Formsigtosen", 4, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPCGL"   && so no C:\4c (acrescentado na mescla)
            MenuExecutar_4c("AbrirFormSigOpCgl", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPCHR"   && so no C:\4c (acrescentado na mescla)
            MenuExecutar_4c("AbrirFormSIGOPCHR", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPPEN"   && so no C:\4c (acrescentado na mescla)
            MenuExecutar_4c("AbrirFormSIGOPPEN", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        CASE loc_cTela == "SIGOPSAT"   && so no C:\4c (acrescentado na mescla)
            MenuExecutar_4c("AbrirFormsigopsat", 0, loc_nArgs, par_p1, par_p2, par_p3, par_p4, par_p5, par_p6, par_p7)
        OTHERWISE
            MenuTelaNaoMigrada_4c(loc_cTela)
    ENDCASE
ENDPROC

*-- Menu extra "Testes": telas migradas que nao estao no menu legado
PROCEDURE MenuTestes_4c()
    LOCAL loc_cPopup, loc_nBar
    loc_cPopup = "TESTES4C"
    DEFINE PAD TESTES4C OF _MSYSMENU PROMPT "Testes"
    ON PAD TESTES4C OF _MSYSMENU ACTIVATE POPUP TESTES4C
    DEFINE POPUP TESTES4C MARGIN
    loc_nBar = 0
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDALE - Alerta"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDALE"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDBLQ - Cadastro de Bloqueios por Periodo"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDBLQ"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDCCP - Parametriza" + CHR(231) + CHR(227) + "o do Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDCCP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDCLC - Cadastro de Comparativos Entre Locais"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDCLC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDCLI - Cadastro de Cliente"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDCLI"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDCMP - Cadastro de Compra Para"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDCMP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDCMR - Itens"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDCMR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDCRF - Contagem de Refer" + CHR(234) + "ncia"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDCRF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDDCC - Descontos Concedido no Caixa"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDDCC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDEMA - Cadastro de Email"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDEMA"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDEND - Cadastro de Endere" + CHR(231) + "os"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDEND"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFAPF - Form1"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFAPF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFAPP - Form1"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFAPP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFOP - Fornecedores do Produto"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFOP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFPB - Cadastro de BIN"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFPB"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFPD - Cond.Pagto Por Tab.Desconto"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFPD"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFPM - Valor M" + CHR(237) + "nimo por Condi" + CHR(231) + CHR(227) + "o de Pagamento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFPM"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFPN - Tabelas de Desconto"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFPN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFPO - Condi" + CHR(231) + CHR(227) + "o de Pagamento Por Opera" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFPO"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFPP - Desconto por No. de Parcelas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFPP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDFTE - Cadastro de Fichas T" + CHR(233) + "cnicas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDFTE"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDGCP - Cadastro de Grupo/Conta Permitidas/N" + CHR(227) + "o Permitidas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDGCP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDGPS - Grupos de Produtos - Subn" + CHR(237) + "vel"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDGPS"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDGR1 - Gera" + CHR(231) + CHR(227) + "o de Grupos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDGR1"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDGRP - Grupos de Produtos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDGRP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDHOR - Cadastro de Carga Hor" + CHR(225) + "ria"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDHOR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDICD - Duplica" + CHR(231) + CHR(227) + "o dos Tipo de Tributa" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDICD"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDJUS - Cadastro de Justificativas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDJUS"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDLCT - Cadastro de Lan" + CHR(231) + "amentos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDLCT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDLGR - Dados Gerenciais Fiscais"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDLGR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDMOD - Cadastro de Modalidades"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDMOD"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDOCS - Cadastro de Ocasi" + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDOCS"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDORL - Cadastro de Origem"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDORL"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDPGB - Hist" + CHR(243) + "rico dos barras"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDPGB"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDPZO - Prazo / Conta de Entrega"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDPZO"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDSED - Etiquetas de Sedex"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDSED"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDSOC - Cadastro de Meios de Comunica" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDSOC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDTBD - Tabelas de Desconto"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDTBD"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDTBI - Relat" + CHR(243) + "rio de Tabelas de Refer" + CHR(234) + "ncia"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDTBI"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDTBO - Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDTBO"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDTPG - Tipos de Transporte Autom" + CHR(225) + "tico"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDTPG"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDTPR - Subtipos de Transportes"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDTPR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGCDUEP - Cadastro de Usuarios Fixos Por Empresa"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGCDUEP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGFIPAF - Gera xml PAF-ECF para o FISCO (Redu" + CHR(231) + CHR(227) + "o Z)"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGFIPAF", .F., .F., "REDUCAOZ"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVATE - Registra os atendimentos dos vendedores"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVATE"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVCAB - Movimenta" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVCAB"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVCHV - Chaves"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVCHV"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVCTH - Hist" + CHR(243) + "rico de Cota" + CHR(231) + CHR(245) + "es"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVCTH"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVDOC - Emiss" + CHR(227) + "o do Documento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVDOC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVITN - Caixa"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVITN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVITS - Caixa"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVITS"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVMEN - Mensagens"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVMEN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVPEN - Pendentes"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVPEN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVSBN - Subn" + CHR(237) + "veis"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVSBN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVTI2 - T" + CHR(237) + "tulos Gerados"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVTI2"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVTIT - T" + CHR(237) + "tulos Gerados"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVTIT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVTTA - Impostos Gerados na Movimenta" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVTTA"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGMVVDE - Vendedores"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGMVVDE"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDM10 - Resumo da Movimenta" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDM10"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDM11 - Pagamento de Servi" + CHR(231) + "os"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDM11"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDM12 - Retrabalhos j" + CHR(225) + " Realizados"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDM12"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDM13 - Checagem de Devolu" + CHR(231) + CHR(227) + "o de Pedras"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDM13"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDM14 - Rateio de Componentes"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDM14"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMEN - Mensagens"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMEN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP1 - Componentes Agregados"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP1"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP2 - Componentes"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP2"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP3 - Emiss" + CHR(227) + "o de Etiquetas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP3"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP4 - Desagregar Componentes Agregados"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP4"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP5 - Movimenta" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP5"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP6 - Movimenta" + CHR(231) + CHR(227) + "o de Ind" + CHR(250) + "stria"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP6"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP7 - Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP7"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP8 - Rela" + CHR(231) + CHR(227) + "o de OPs com N" + CHR(227) + "o-Confirmidades"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP8"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDMP9 - Pesagem de Pe" + CHR(231) + "as"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDMP9"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPDPNS - Pendentes"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPDPNS"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRALE - "
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRALE"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCAR - Caracter" + CHR(237) + "sticas do Produto"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCAR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCIC - Escolha de " + CHR(205) + "cones"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCIC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCOM - Estoque M" + CHR(225) + "ximo"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCOM"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCOT - Cota" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCOT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCPD - Capacidade Produtiva"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCPD"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCPR - Confer" + CHR(234) + "ncia e Reserva de Produ" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCPR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRCTC - Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRCTC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRDFT - Sitef - Cart" + CHR(227) + "o de D" + CHR(233) + "bito"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRDFT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPREMA - Processamento e Gera" + CHR(231) + "ao de Email"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPREMA"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPREML - ALERTA - Email"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPREML"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPREOP - Opera" + CHR(231) + CHR(245) + "es"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPREOP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRES2 - "
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRES2"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRFTP - Transfer" + CHR(234) + "ncia e Recebimento de arquivos via FTP"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRFTP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRGF2 - \"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRGF2"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRGL2 - Opera" + CHR(231) + CHR(245) + "es Selecionadas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRGL2"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRGLOT - Form1"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRGLOT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRGLP - Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRGLP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRGLX - Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRGLX"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRGST - Gera" + CHR(231) + CHR(227) + "o de Movimenta" + CHR(231) + CHR(245) + "es de Estoque"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRGST"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRHPR - Hist" + CHR(243) + "rico de Produtos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRHPR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRIBB - Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRIBB"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRIBL - Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRIBL"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRICO - Form1"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRICO"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRIFF - Form1"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRIFF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRINS - Informa" + CHR(231) + CHR(245) + "es do Servi" + CHR(231) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRINS"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRITE - Itens"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRITE"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPROEF - Selecao da Transacao"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPROEF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPROER - Reimpressao do SiTef"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPROER"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRPCP - Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para Planejamento de Produ" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRPCP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRPDF - Gera" + CHR(231) + CHR(227) + "o de PDF e E-mail"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRPDF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRPPP - Pesquisa de Produtos por Conta"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRPPP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRPRO - Caracter" + CHR(237) + "sticas de Produtos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRPRO"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRSCN - Libera" + CHR(231) + CHR(227) + "o de Acesso ao Sistema"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRSCN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRSER - Servi" + CHR(231) + "os lan" + CHR(231) + "ados"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRSER"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRSLP - Sele" + CHR(231) + CHR(227) + "o Lista de Pre" + CHR(231) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRSLP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRSTF - Senha de Risco"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRSTF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRTAM - Peso m" + CHR(233) + "dio por tamanho"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRTAM"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRTAR - ACB"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRTAR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRTEF - Administra" + CHR(231) + CHR(227) + "o do TEF"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRTEF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRTFH - SiTef - Consulta de Cheque"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRTFH"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGPRTRF - Rela" + CHR(231) + CHR(227) + "o de Produtos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGPRTRF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGRECGC - Relat" + CHR(243) + "rio Gen" + CHR(233) + "rico de Compras"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGRECGC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGRECGP - Relat" + CHR(243) + "rio de Composi" + CHR(231) + CHR(227) + "o de Produtos"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGRECGP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGRECGR - Relat" + CHR(243) + "rio de Rastreabilidade"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGRECGR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGRECMG - Gr" + CHR(225) + "fico dos Clientes que Mais Compram"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGRECMG"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGRECRF - Rela" + CHR(231) + CHR(227) + "o de Contagem por Referencia"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGRECRF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREDCO - Impress" + CHR(227) + "o de Documento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREDCO"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREDCT - Impress" + CHR(227) + "o de Documento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREDCT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREDCU - Impress" + CHR(227) + "o de Documento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREDCU"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREDIF - Diferen" + CHR(231) + "as Encontradas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREDIF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREECH - Emiss" + CHR(227) + "o de Cheque"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREECH"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREEQT - Estoque Retroativo"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREEQT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREETP - Impress" + CHR(227) + "o de Etiquetas de Opera" + CHR(231) + CHR(245) + "es"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREETP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREFC2 - Fechamento de Caixa"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREFC2"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREFTP - Ficha T" + CHR(233) + "cnica do Produto"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREFTP"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREGLA - Form1"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREGLA"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREIDT - Impress" + CHR(227) + "o de Documento de T" + CHR(237) + "tulo"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREIDT"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREIFX - Documento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREIFX"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREIIV - Impress" + CHR(227) + "o de Invoice"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREIIV"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREIMC - Impress" + CHR(227) + "o de Cartas"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREIMC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREINF - Impress" + CHR(227) + "o de Nota Fiscal"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREINF"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREINR - Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREINR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREIPC - Impress" + CHR(227) + "o da Rela" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREIPC"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREIR1 - Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREIR1"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREJOB - Impress" + CHR(227) + "o de Documento"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREJOB"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGREJUR - Lan" + CHR(231) + "amento de Juros"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGREJUR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGTOSEN - Acesso ao Sistema"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGTOSEN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGOPCGL - Historico de Locais"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGOPCGL"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGOPCHR - Relatorio de Cheques"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGOPCHR"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGOPPEN - Pendencias de Baixa em Subnivel"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGOPPEN"
    loc_nBar = loc_nBar + 1
    = MenuChecarSub_4c(@loc_cPopup, @loc_nBar)
    DEFINE BAR loc_nBar OF (loc_cPopup) PROMPT "SIGOPSAT - SAT-CF-e"
    ON SELECTION BAR loc_nBar OF (loc_cPopup) DO MenuAbrirTela_4c WITH "SIGOPSAT"
ENDPROC

*------------------------------------------------------------------------------
* SairSistema - Encerra o sistema
*------------------------------------------------------------------------------
PROCEDURE SairSistema()
    LOCAL lnResposta

    lnResposta = MESSAGEBOX("Deseja realmente sair do sistema?", ;
                            36, ;
                            "Confirmar Sa" + CHR(237) + "da")

    IF lnResposta = 6  && Sim
        CLEAR EVENTS
        SET SYSMENU TO DEFAULT
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* SobreSistema - Exibe informacoes sobre o sistema
*------------------------------------------------------------------------------
PROCEDURE SobreSistema()
    LOCAL lcMensagem

    lcMensagem = ObterVersaoCompleta() + CHR(13) + CHR(13) + ;
                 "Sistema desenvolvido em Visual FoxPro 9" + CHR(13) + ;
                 "Arquitetura: SOLID + Camadas" + CHR(13) + CHR(13) + ;
                 CHR(169) + " " + TRANSFORM(YEAR(DATE())) + " - " + APP_EMPRESA

    MESSAGEBOX(lcMensagem, 64, "Sobre o Sistema")
ENDPROC

*------------------------------------------------------------------------------
* TestarConexaoBD - Testa conexao com banco de dados
*------------------------------------------------------------------------------
PROCEDURE TestarConexaoBD()
    IF TestarConexao()
        MESSAGEBOX("Conex" + CHR(227) + "o com banco de dados: OK", 64, "Teste de Conex" + CHR(227) + "o")
    ELSE
        MESSAGEBOX("Falha na conex" + CHR(227) + "o com banco de dados!", 16, "Teste de Conex" + CHR(227) + "o")
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCor - Abre formulario de cadastro de cores
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCor()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormCor")
        loForm = CREATEOBJECT("FormCor")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cores" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cores:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormGpe - Abre formulario de cadastro de Grupos Operacionais
*------------------------------------------------------------------------------
PROCEDURE AbrirFormGpe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormGpe")
        loForm = CREATEOBJECT("FormGpe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Grupos Operacionais" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos Operacionais:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCargo - Abre formulario de cadastro de cargos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCargo()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormCargo")
        loForm = CREATEOBJECT("FormCargo")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cargos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cargos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDepartamento - Abre formulario de cadastro de departamentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDepartamento()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormDepartamento")
        loForm = CREATEOBJECT("FormDepartamento")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Departamentos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Departamentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReInf - Abre formulario de Impressao de Nota Fiscal
* Nota: este form normalmente recebe parametros (empresa/operacao/numero/serie)
* quando chamado de telas operacionais. Sem parametros, abre em estado vazio.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReInf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReInf")
        loForm = CREATEOBJECT("FormSigReInf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Nota Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Nota Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormProduto - Abre formulario de cadastro de produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormProduto()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormProduto")
        loForm = CREATEOBJECT("FormProduto")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormTam - Abre formulario de cadastro de Tamanhos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTam()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTam")
        loForm = CREATEOBJECT("FormTam")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tamanhos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tamanhos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormProcessamentoBloqueioContas - Abre formulario de processamento de bloqueio/desbloqueio de contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormProcessamentoBloqueioContas()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        loForm = CREATEOBJECT("FormProcessamentoBloqueioContas")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de Bloqueio de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Processamento de Bloqueio de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirRelPlanoContas - Abre formulario de relatorio de Plano de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirRelPlanoContas()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRelPlanoContas")
        loForm = CREATEOBJECT("FormRelPlanoContas")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Plano de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Plano de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigregli - Abre formulario de impressao de relatorios/etiquetas de producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigregli(par_nOrdem, par_oParentForm)
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario passando parametros opcionais
        IF PCOUNT() = 0
            GarantirClasse("Formsigregli")
            loForm = CREATEOBJECT("Formsigregli")
        ELSE
            GarantirClasse("Formsigregli")
            loForm = CREATEOBJECT("Formsigregli", par_nOrdem, par_oParentForm)
        ENDIF

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Relat" + CHR(243) + "rios/Etiquetas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Relat" + CHR(243) + "rios/Etiquetas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBloqueioContas - Abre formulario de processamento de bloqueio de contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBloqueioContas()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        loForm = CREATEOBJECT("FormBloqueioContas")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Bloqueio de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Bloqueio de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormUsu - Abre formulario de cadastro de usuarios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUsu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormUsu")
        loForm = CREATEOBJECT("FormUsu")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormacg - Abre formulario de cadastro de acesso de grupos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormacg()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormAcg")
        loForm = CREATEOBJECT("FormAcg")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso de Grupos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso de Grupos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSrv - Abre formulario de cadastro de servicos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSrv()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSER")
        loForm = CREATEOBJECT("FormSER")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Servi" + CHR(231) + "os" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Servi" + CHR(231) + "os:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormpgr - Abre formulario de Contas a Pagar e Receber
*------------------------------------------------------------------------------
PROCEDURE AbrirFormpgr()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formpgr")
        loForm = CREATEOBJECT("Formpgr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Contas a Pagar/Receber" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Contas a Pagar/Receber:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPGCNB - Abre formulario de Geracao de Arquivos CNAB - Pagamentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPGCNB()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPGCNB")
        loForm = CREATEOBJECT("FormSIGPGCNB")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o CNAB" + CHR(13) + ;
                   "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        MsgErro("Erro ao abrir Gera" + CHR(231) + CHR(227) + "o CNAB: " + loException.Message, "Erro")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGBLCTA - Abre formulario de Processamento para Bloqueio de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGBLCTA()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGBLCTA")
        loForm = CREATEOBJECT("FormSIGBLCTA")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de Bloqueio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Processamento de Bloqueio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigmvcab - Abre formulario de Movimentacao de Estoque/Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvcab()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigmvcab")
        loForm = CREATEOBJECT("Formsigmvcab")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigatcrp - Abre formulario de relatorio Analitico de Atendimentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigatcrp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigatcrp")
        loForm = CREATEOBJECT("Formsigatcrp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Anal" + CHR(237) + "tico de Atendimentos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Anal" + CHR(237) + "tico de Atendimentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAUP - Abre formulario de relatorio de Tipos de Autorizacoes de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAUP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAUP")
        loForm = CREATEOBJECT("FormSIGREAUP")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Autoriza" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Tipos de Autoriza" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigopind - Abre formulario de Conta Corrente Individual
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopind()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopind")
        loForm = CREATEOBJECT("Formsigopind")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Conta Corrente Individual" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Conta Corrente Individual:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrepes - Abre formulario de relatorio de Posicao de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrepes()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrepes")
        loForm = CREATEOBJECT("Formsigrepes")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigmvccr - Abre formulario de Conta Corrente Geral
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvccr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigmvccr")
        loForm = CREATEOBJECT("Formsigmvccr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario Formsigmvccr" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Conta Corrente Geral:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormcfo - Abre formulario de cadastro de CFOP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcfo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcfo")
        loForm = CREATEOBJECT("Formcfo")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de CFOP" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de CFOP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormccr - Abre formulario de cadastro de Grupos de Conta Corrente
*------------------------------------------------------------------------------
PROCEDURE AbrirFormccr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formccr")
        loForm = CREATEOBJECT("Formccr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Grupos de C/C" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos de C/C:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormACE - Abre formulario de Acesso de Empresas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormACE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormACE")
        loForm = CREATEOBJECT("FormACE")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso de Empresas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso de Empresas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUfs - Abre formulario de cadastro de Estados (UFs)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUfs()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormUfs")
        loForm = CREATEOBJECT("FormUfs")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Estados (UFs)" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Estados (UFs):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopdivDivisao - Abre Separa Industrializacao (modo Divisao)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopdivDivisao()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopdiv")
        loForm = CREATEOBJECT("Formsigopdiv", "D")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Separa Industrializa" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Separa Industrializa" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopdivReinicia - Abre Reinicia Industrializacao (modo Reinicio)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopdivReinicia()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopdiv")
        loForm = CREATEOBJECT("Formsigopdiv", "R")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Reinicia Industrializa" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Reinicia Industrializa" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMDETQ - Abre formulario de Mudanca de Cor/Tamanho de Etiqueta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMDETQ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGMDETQ")
        loForm = CREATEOBJECT("FormSIGMDETQ")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Muda Cor/Tamanho Etiqueta" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Muda Cor/Tamanho Etiqueta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmdmll - Abre formulario de Selecao Manual de Mailing
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmdmll()
    LOCAL loForm, loException, lcMensagem

    loForm = .NULL.

    *-- O TRY cobre SO a CRIACAO; o Show() modal fica FORA (CLAUDE.md #29)
    TRY
        GarantirClasse("Formsigmdmll")
        loForm = CREATEOBJECT("Formsigmdmll")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Sele" + CHR(231) + CHR(227) + "o Manual de Mailing:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmktcl - Abre formulario de Telemarketing (CRM)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmktcl()
    LOCAL loForm, loException, lcMensagem

    loForm = .NULL.

    *-- O TRY cobre SO a CRIACAO; o Show() modal fica FORA (CLAUDE.md #29)
    TRY
        GarantirClasse("Formsigmktcl")
        loForm = CREATEOBJECT("Formsigmktcl")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Telemarketing:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmlmlm - Abre formulario de Selecao de Filtros de Mailing (CRM)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmlmlm()
    LOCAL loForm, loException, lcMensagem

    loForm = .NULL.

    *-- O TRY cobre SO a CRIACAO; o Show() modal fica FORA (CLAUDE.md #29)
    TRY
        GarantirClasse("Formsigmlmlm")
        loForm = CREATEOBJECT("Formsigmlmlm")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Sele" + CHR(231) + CHR(227) + "o de Filtros de Mailing:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigAcCcr - Abre formulario de Acesso a Conta Corrente
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigAcCcr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGACGCT")
        loForm = CREATEOBJECT("FormSIGACGCT")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Acesso a Conta Corrente" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Acesso a Conta Corrente:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREVIS - Abre formulario de Relatorio de Visitas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREVIS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREVIS")
        loForm = CREATEOBJECT("FormSIGREVIS")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Visitas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Visitas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrevto - Abre formulario de Relatorio Total Por Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrevto()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrevto")
        loForm = CREATEOBJECT("Formsigrevto")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Total Por Opera" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Total Por Opera" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReAac - Abre formulario de Relatorio do Log de Acessos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReAac()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReAac")
        loForm = CREATEOBJECT("FormSigReAac")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio do Log de Acessos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio do Log de Acessos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREADS - Abre formulario de Relatorio de Descontos/Acrescimos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREADS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREADS")
        loForm = CREATEOBJECT("FormSIGREADS")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Descontos/Acr" + ;
                        CHR(233) + "scimos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Descontos/Acr" + ;
                     CHR(233) + "scimos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAEG - Abre formulario de Analise de Estoque por Grande Grupo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAEG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAEG")
        loForm = CREATEOBJECT("FormSIGREAEG")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de Estoque por Grande Grupo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de Estoque por Grande Grupo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAGV - Abre formulario de Acompanhamento Por Grupo de Venda
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAGV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAGV")
        loForm = CREATEOBJECT("FormSIGREAGV")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Acompanhamento Por Grupo de Venda" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Acompanhamento Por Grupo de Venda:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReAiv - Abre formulario de Analise Entre Inventarios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReAiv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReAiv")
        loForm = CREATEOBJECT("FormSigReAiv")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar An" + CHR(225) + "lise Entre Invent" + CHR(225) + "rios" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise Entre Invent" + CHR(225) + "rios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreani - Abre formulario de Relatorio de Aniversariantes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreani()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreani")
        loForm = CREATEOBJECT("Formsigreani")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Aniversariantes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Aniversariantes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreanr - Abre formulario de Relatorio de Resultados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreanr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreanr")
        loForm = CREATEOBJECT("Formsigreanr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Resultados" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Resultados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreapp - Abre formulario de Relatorio de Analise a Pagar/Receber
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreapp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreapp")
        loForm = CREATEOBJECT("Formsigreapp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de An" + CHR(225) + "lise a Pagar / Receber" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de An" + CHR(225) + "lise a Pagar / Receber:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAPR - Abre formulario de Relatorio de Alteracoes de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAPR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAPR")
        loForm = CREATEOBJECT("FormSIGREAPR")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Altera" + CHR(231) + ;
                        CHR(245) + "es de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Altera" + CHR(231) + ;
                     CHR(245) + "es de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReAtm - Abre formulario de Analise por Tipo de Material
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReAtm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReAtm")
        loForm = CREATEOBJECT("FormSigReAtm")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar An" + CHR(225) + "lise por Tipo de Material" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise por Tipo de Material:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreato - Abre formulario de Analise de Estoque por Tipo de Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreato()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreato")
        loForm = CREATEOBJECT("Formsigreato")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de Estoque por Tipo de Opera" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de Estoque por Tipo de Opera" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrebal - Abre formulario de Relatorio de Balanco
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrebal()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrebal")
        loForm = CREATEOBJECT("Formsigrebal")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReCgc - Abre formulario de Relatorio Generico de Compras
*   Parametros Grupo e Conta sao passados vazios ao abrir pelo menu;
*   o subtitulo do relatorio exibe apenas "GRUPO : /CONTA : " neste caso.
*   Para abrir com contexto especifico, chamar diretamente com os parametros.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReCgc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReCgc")
        loForm = CREATEOBJECT("FormSigReCgc", "", "")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Gen" + CHR(233) + "rico de Compras" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Gen" + CHR(233) + "rico de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecgp - Abre formulario de Relatorio de Composicao de Produtos
*   Abre standalone (sem form pai); tipo 5 requer form pai com filtro de
*   operacao. Para abrir com contexto especifico, chamar com par_oParentForm.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecgp(par_oParentForm)
    LOCAL loForm, loException

    TRY
        IF VARTYPE(par_oParentForm) = "O"
            GarantirClasse("Formsigrecgp")
            loForm = CREATEOBJECT("Formsigrecgp", par_oParentForm)
        ELSE
            GarantirClasse("Formsigrecgp")
            loForm = CREATEOBJECT("Formsigrecgp")
        ENDIF

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Composi" + ;
                CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Composi" + ;
                     CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreche - Abre formulario de Relatorio de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreche()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreche")
        loForm = CREATEOBJECT("Formsigreche")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecch - Abre formulario de Acompanhamento da Carteira de Clientes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecch()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecch")
        loForm = CREATEOBJECT("Formsigrecch")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Acompanhamento da Carteira de Clientes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Acompanhamento da Carteira de Clientes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrechp - Abre formulario de Relatorio de Cheques Pendentes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrechp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrechp")
        loForm = CREATEOBJECT("Formsigrechp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques Pendentes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecmc - Abre relatorio de Clientes que Mais/Menos/Nao Compram
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecmc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecmc")
        loForm = CREATEOBJECT("Formsigrecmc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Clientes que " + ;
                "Mais/Menos/N" + CHR(227) + "o Compram" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Clientes que " + ;
                     "Mais/Menos/N" + CHR(227) + "o Compram:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecmm - Abre formulario de Relatorio de Mapa de Comissao Por Vendedor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecmm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecmm")
        loForm = CREATEOBJECT("Formsigrecmm")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Mapa de Comiss" + ;
                        CHR(227) + "o Por Vendedor" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Mapa de Comiss" + ;
                     CHR(227) + "o Por Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


PROCEDURE AbrirFormSigReCmp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReCmp")
        loForm = CREATEOBJECT("FormSigReCmp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Listagem de Composi" + CHR(231) + CHR(227) + ;
                        "o Por Movimenta" + CHR(231) + CHR(227) + "o/OP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Listagem de Composi" + CHR(231) + CHR(227) + ;
                     "o Por Movimenta" + CHR(231) + CHR(227) + "o/OP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECMV - Abre formulario de Relatorio CMV - Custo Medio de Venda
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECMV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECMV")
        loForm = CREATEOBJECT("FormSIGRECMV")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio CMV - Custo M" + ;
                        CHR(233) + "dio de Venda" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio CMV - Custo M" + ;
                     CHR(233) + "dio de Venda:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECND - Abre formulario de Relatorio de Posicao de Lancamentos Nao Conciliados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECND()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECND")
        loForm = CREATEOBJECT("FormSIGRECND")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Posi" + ;
                        CHR(231) + CHR(227) + "o de Lan" + CHR(231) + ;
                        "amentos N" + CHR(227) + "o Conciliados" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Posi" + ;
                     CHR(231) + CHR(227) + "o de Lan" + CHR(231) + ;
                     "amentos N" + CHR(227) + "o Conciliados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecnt - Abre formulario de Relatorio de Contagem por Localizacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecnt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecnt")
        loForm = CREATEOBJECT("Formsigrecnt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Contagem por " + ;
                        "Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Contagem por " + ;
                     "Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecrf - Abre formulario de Relatorio de Contagem por Referencia
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecrf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecrf")
        loForm = CREATEOBJECT("Formsigrecrf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Contagem por " + ;
                        "Refer" + CHR(234) + "ncia" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Contagem por " + ;
                     "Refer" + CHR(234) + "ncia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecog - Abre formulario de Relatorio de Comissao por Grupo de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecog()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecog")
        loForm = CREATEOBJECT("Formsigrecog")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                        "o por Grupo de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                     "o por Grupo de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecom - Abre formulario de Relatorio de Comissao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecom()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecom")
        loForm = CREATEOBJECT("Formsigrecom")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecop - Abre formulario de Relatorio de Comissoes por Recebimento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecop()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecop")
        loForm = CREATEOBJECT("Formsigrecop")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(245) + "es por Recebimento" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(245) + "es por Recebimento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecor - Abre formulario de Relatorio de Comissao Pendente por Vendedor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecor()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecor")
        loForm = CREATEOBJECT("Formsigrecor")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + ;
                        CHR(227) + "o Pendente por Vendedor" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + ;
                     CHR(227) + "o Pendente por Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecpe - Abre formulario de Relatorio de Divergencias em Estoques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecpe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecpe")
        loForm = CREATEOBJECT("Formsigrecpe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Diverg" + CHR(234) + ;
                        "ncias em Estoques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Diverg" + CHR(234) + ;
                     "ncias em Estoques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECPM - Abre formulario de Relatorio de Composicao por OP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECPM()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECPM")
        loForm = CREATEOBJECT("FormSIGRECPM")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Listagem de Composi" + CHR(231) + CHR(227) + ;
                        "o por OP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Listagem de Composi" + CHR(231) + CHR(227) + ;
                     "o por OP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecpr - Abre formulario de Relatorio de Cheques Prorrogados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecpr")
        loForm = CREATEOBJECT("Formsigrecpr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques Prorrogados" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques Prorrogados:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecrp - Abre formulario de Relatorio de Debitos/Creditos Pendentes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecrp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecrp")
        loForm = CREATEOBJECT("Formsigrecrp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de D" + CHR(233) + ;
                        "bitos/Cr" + CHR(233) + "ditos Pendentes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de D" + CHR(233) + ;
                     "bitos/Cr" + CHR(233) + "ditos Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecrt - Abre relatorio de Cheques da Carteira
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecrt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecrt")
        loForm = CREATEOBJECT("Formsigrecrt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques Da Carteira" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques Da Carteira:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


PROCEDURE AbrirFormsigrecsm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecsm")
        loForm = CREATEOBJECT("Formsigrecsm")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                        "o por Condi" + CHR(231) + CHR(227) + "o de Pagamento" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                     "o por Condi" + CHR(231) + CHR(227) + "o de Pagamento:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrectc - Abre formulario de relatorio de Movimentacao de Cartoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrectc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrectc")
        loForm = CREATEOBJECT("Formsigrectc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                        "o de Cart" + CHR(245) + "es" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                     "o de Cart" + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECTP - Abre formulario de relatorio de Cotacao de Compras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECTP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECTP")
        loForm = CREATEOBJECT("FormSIGRECTP")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cota" + CHR(231) + CHR(227) + ;
                        "o de Compras" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cota" + CHR(231) + CHR(227) + ;
                     "o de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReDdp - Abre formulario de Relatorio Demonstrativo de Balanco
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReDdp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReDdp")
        loForm = CREATEOBJECT("FormSigReDdp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Demonstrativo de Balan" + CHR(231) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Demonstrativo de Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREDES - Abre formulario de Relatorio de Cotas de Desconto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREDES()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREDES")
        loForm = CREATEOBJECT("FormSIGREDES")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cotas de Desconto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cotas de Desconto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReDif - Abre visualizador de Diferencas Encontradas (Contabilidade)
*   NOTA: Este form recebe DataSessionId do form chamador (movaux/dif2).
*   Quando aberto do menu sem contexto, o grid ficara vazio.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReDif()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReDif")
        loForm = CREATEOBJECT("FormSigReDif")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Visualizador de Diferen" + CHR(231) + "as Encontradas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Visualizador de Diferen" + CHR(231) + "as Encontradas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigredoc - Abre formulario de Impressao de Documento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigredoc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigredoc")
        loForm = CREATEOBJECT("Formsigredoc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Documento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Documento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReDpD - Abre formulario de Relatorio de Analise de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReDpD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReDpD")
        loForm = CREATEOBJECT("FormSigReDpD")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de An" + CHR(225) + ;
                        "lise de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de An" + CHR(225) + ;
                     "lise de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigredtv - Abre formulario de Demonstrativo de Conta Corrente (Tipo=1)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigredtv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigredtv")
        loForm = CREATEOBJECT("Formsigredtv", 1)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Demonstrativo de Conta Corrente" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Demonstrativo de Conta Corrente:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigremat - Abre formulario de Mapa de Contas (Tipo=2)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigremat()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigredtv")
        loForm = CREATEOBJECT("Formsigredtv", 2)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Mapa de Contas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Mapa de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEch()
    MsgAviso("Emiss" + CHR(227) + "o de Cheque deve ser aberta a partir do m" + ;
             CHR(243) + "dulo Contas a Pagar." + CHR(13) + CHR(13) + ;
             "Acesse: Movimentos > Contas a Pagar e selecione um t" + ;
             CHR(237) + "tulo para emitir o cheque.", ;
             "Emiss" + CHR(227) + "o de Cheque")
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREEGG - Abre formulario de Posicao de Estoque por Grande Grupo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREEGG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREEGG")
        loForm = CREATEOBJECT("FormSIGREEGG")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque por Grande Grupo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque por Grande Grupo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreegp - Abre formulario de Posicao de Estoque por Grupo de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreegp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreegp")
        loForm = CREATEOBJECT("Formsigreegp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreeqe - Abre relatorio de Posicao de Etiquetas por Empresa
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreeqe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreeqe")
        loForm = CREATEOBJECT("Formsigreeqe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Etiquetas por Empresa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Etiquetas por Empresa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREEQR - Abre relatorio de Posicao de Estoque Retroativo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREEQR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREEQR")
        loForm = CREATEOBJECT("FormSIGREEQR")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque Retroativo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque Retroativo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEsp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReEsp")
        loForm = CREATEOBJECT("FormSigReEsp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Estat" + CHR(237) + "stica de Pedidos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Estat" + CHR(237) + "stica de Pedidos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReEtl - Abre formulario de relatorio de Estoque Por Localizacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEtl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReEtl")
        loForm = CREATEOBJECT("FormSigReEtl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Estoque Por Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Estoque Por Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREEUN - Abre relatorio de Posicao de Estoque por Unidade
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREEUN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREEUN")
        loForm = CREATEOBJECT("FormSIGREEUN")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque por Unidade" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque por Unidade:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReEvd - Abre relatorio Demonstrativo de Envelopes Duplicados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEvd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReEvd")
        loForm = CREATEOBJECT("FormSigReEvd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Demonstrativo de Envelopes Duplicados" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Demonstrativo de Envelopes Duplicados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefc2 - Abre formulario de relatorio de Fechamento de Caixa
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefc2()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefc2")
        loForm = CREATEOBJECT("Formsigrefc2")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fechamento de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fechamento de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefcx - Abre relatorio Fechamento de Caixa (completo)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefcx()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefcx")
        loForm = CREATEOBJECT("Formsigrefcx")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fechamento de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fechamento de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefcd - Abre relatorio Informativo de Vendas Diarias
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefcd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefcd")
        loForm = CREATEOBJECT("Formsigrefcd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Informativo de Vendas Di" + ;
                CHR(225) + "rias" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Informativo de Vendas Di" + ;
                     CHR(225) + "rias:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefec - Abre relatorio Fechamento de Caixa (migrado de SIGREFEC.SCX)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefec")
        loForm = CREATEOBJECT("Formsigrefec")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fechamento de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fechamento de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreffi - Abre relatorio de Fluxo Financeiro Analitico
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreffi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreffi")
        loForm = CREATEOBJECT("Formsigreffi")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fluxo Financeiro - Anal" + CHR(237) + "tico" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fluxo Financeiro - Anal" + CHR(237) + "tico:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreffn - Abre relatorio de Fluxo Financeiro Sintetico
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreffn()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreffn")
        loForm = CREATEOBJECT("Formsigreffn")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fluxo Financeiro - Sint" + CHR(233) + "tico" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fluxo Financeiro - Sint" + CHR(233) + "tico:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREFUN - Abre relatorio de Relacao de Tubos Fundicao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREFUN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREFUN")
        loForm = CREATEOBJECT("FormSIGREFUN")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o Tubos Fundi" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o Tubos Fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREFXV - Abre formulario de Relatorio de Posicao de Estoque por Grupo/Faixa de Valor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREFXV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREFXV")
        loForm = CREATEOBJECT("FormSIGREFXV")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Posi" + CHR(231) + CHR(227) + ;
                "o de Estoque por Grupo/Faixa de Valor" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + ;
                     "o de Estoque por Grupo/Faixa de Valor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREGDP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREGDP")
        loForm = CREATEOBJECT("FormSIGREGDP")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Emiss" + CHR(227) + ;
                "o Global de Duplicatas/Boletos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Emiss" + CHR(227) + "o Global de Duplicatas/Boletos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigregnf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigregnf")
        loForm = CREATEOBJECT("Formsigregnf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Emiss" + CHR(227) + ;
                "o Global de Nota Fiscal" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Emiss" + CHR(227) + "o Global de Nota Fiscal:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrehbr - Abre formulario de Relatorio Codigos de Barras Por Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrehbr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrehbr")
        loForm = CREATEOBJECT("Formsigrehbr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de C" + CHR(243) + ;
                "digos de Barras Por Estoque" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir C" + CHR(243) + "digos de Barras Por Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREHCP - Abre formulario de Relatorio Historico de Custo de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREHCP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREHCP")
        loForm = CREATEOBJECT("FormSIGREHCP")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Hist" + CHR(243) + ;
                "rico de Custo de Produtos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Hist" + CHR(243) + "rico de Custo de Produtos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReHev - Abre formulario de relatorio Historico de Envelopes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReHev()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReHev")
        loForm = CREATEOBJECT("FormSigReHev")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Hist" + CHR(243) + "rico de Envelopes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Hist" + CHR(243) + "rico de Envelopes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREHPE - Abre formulario de relatorio Resumo de Cheques Pendentes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREHPE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREHPE")
        loForm = CREATEOBJECT("FormSIGREHPE")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Resumo de Cheques Pendentes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Resumo de Cheques Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrehpr - Abre formulario de relatorio Historico de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrehpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrehpr")
        loForm = CREATEOBJECT("Formsigrehpr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Hist" + CHR(243) + ;
                       "rico de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Hist" + CHR(243) + "rico de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrehtc - Abre formulario de Relatorio de Cheques Emitidos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrehtc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrehtc")
        loForm = CREATEOBJECT("Formsigrehtc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cheques Emitidos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cheques Emitidos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREIDC - Abre formulario de Relatorio de Identificacao de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREIDC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREIDC")
        loForm = CREATEOBJECT("FormSIGREIDC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Identifica" + ;
                        CHR(231) + CHR(227) + "o de Contas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Identifica" + ;
                     CHR(231) + CHR(227) + "o de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIdt - Abre formulario de Impressao de Documento de Titulo
* Parametros opcionais: pEmp, pDop, pNum, pNumF, pDir
* (Normalmente chamado por outros forms com parametros pre-preenchidos)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIdt(par_pEmp, par_pDop, par_pNum, par_pNumF, par_pDir)
    LOCAL loForm, loException
    LOCAL loc_cEmp, loc_cDop, loc_cNum, loc_nNumF, loc_cDir

    loc_cEmp  = IIF(TYPE("par_pEmp")  = "C", par_pEmp,  "")
    loc_cDop  = IIF(TYPE("par_pDop")  = "C", par_pDop,  "")
    loc_cNum  = IIF(TYPE("par_pNum")  = "C", par_pNum,  "")
    loc_nNumF = IIF(TYPE("par_pNumF") = "N", par_pNumF, 0)
    loc_cDir  = IIF(TYPE("par_pDir")  = "C", par_pDir,  "")

    TRY
        GarantirClasse("FormSigReIdt")
        loForm = CREATEOBJECT("FormSigReIdt", "", loc_cEmp, loc_cDop, loc_cNum, loc_nNumF, loc_cDir)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + ;
                        CHR(227) + "o de Documento de T" + CHR(237) + "tulo" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Documento de T" + CHR(237) + "tulo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIfp - Abre formulario de Relatorio de Falhas / Perdas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIfp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReIfp")
        loForm = CREATEOBJECT("FormSigReIfp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Falhas / Perdas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Falhas / Perdas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreifx - Abre formulario de impressao de documentos comerciais
*   NOTA: Normalmente chamado por formularios de movimento (SigMvCab) com
*   parametros do documento. Abertura via menu usa empresa corrente sem doc.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreifx()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreifx")
        loForm = CREATEOBJECT("Formsigreifx", ;
            go_4c_Sistema.cCodEmpresa, "", 0, 0, .F.)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o de Documentos Comerciais" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Documentos Comerciais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIiv - Abre formulario de Impressao de Invoice
*   NOTA: Chamado por formularios de movimento com parametros do pedido.
*   par_pEmp   = Codigo da empresa (3 chars)
*   par_pDop   = Codigo da operacao (20 chars)
*   par_nNum   = Numero do pedido
*   par_nTpImp = Tipo de impressao (1=preview, 2=imprimir, 3=auto, 4=prompt+impr)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIiv(par_pEmp, par_pDop, par_nNum, par_nTpImp)
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReIiv")
        loForm = CREATEOBJECT("FormSigReIiv", par_pEmp, par_pDop, par_nNum, par_nTpImp)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o de Invoice" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Invoice:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreimc - Abre formulario de Impressao de Cartas
* Aceita parametros opcionais passados de outro formulario (ex: NF de origem)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreimc(par_cEmp, par_cSerie, par_dEmisDe, par_dEmisAte, ;
                             par_cEDNs, par_cNotaIni, par_cNotaFim)
    LOCAL loForm, loException

    TRY
        IF PCOUNT() = 0
            GarantirClasse("Formsigreimc")
            loForm = CREATEOBJECT("Formsigreimc")
        ELSE
            GarantirClasse("Formsigreimc")
            loForm = CREATEOBJECT("Formsigreimc", par_cEmp, par_cSerie, ;
                        par_dEmisDe, par_dEmisAte, par_cEDNs, par_cNotaIni, par_cNotaFim)
        ENDIF

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o de Cartas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Cartas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreimp - Abre formulario de Relatorio Comparativo de Impostos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreimp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreimp")
        loForm = CREATEOBJECT("Formsigreimp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Comparativo de Impostos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Comparativo de Impostos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreinr - Abre formulario de Relatorio de Inventario
* Requer numero do balanco (consulta o mais recente do banco)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreinr()
    LOCAL loForm, loException, loc_nNumBal, loc_nResult, lcEmpr, loc_cInput
    loc_nNumBal = 0

    TRY
        lcEmpr = go_4c_Sistema.cCodEmpresa
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT MAX(Codigos) AS UltBal FROM SigCdBal WHERE Emps = ?lcEmpr", ;
            "cursor_4c_sigreinr_bal")
        IF loc_nResult > 0 AND USED("cursor_4c_sigreinr_bal")
            SELECT cursor_4c_sigreinr_bal
            GO TOP
            IF !EOF() AND !ISNULL(cursor_4c_sigreinr_bal.UltBal)
                loc_nNumBal = cursor_4c_sigreinr_bal.UltBal
            ENDIF
            USE IN cursor_4c_sigreinr_bal
        ENDIF
    CATCH TO loException
        MsgErro(loException.Message, "Erro")
    ENDTRY

    IF loc_nNumBal <= 0
        loc_cInput = INPUTBOX("Informe o n" + CHR(250) + "mero do Invent" + CHR(225) + "rio:", ;
            "Invent" + CHR(225) + "rio", "")
        IF EMPTY(loc_cInput)
            RETURN
        ENDIF
        loc_nNumBal = VAL(loc_cInput)
        IF loc_nNumBal <= 0
            RETURN
        ENDIF
    ENDIF

    TRY
        GarantirClasse("Formsigreinr")
        loForm = CREATEOBJECT("Formsigreinr", loc_nNumBal)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReInv - Abre formulario de Relatorio de Inventario de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReInv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReInv")
        loForm = CREATEOBJECT("FormSigReInv")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio de Estoque" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreipe - Abre formulario de Impressao de Etiquetas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreipe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreipe")
        loForm = CREATEOBJECT("Formsigreipe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Etiquetas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReIpr")
        loForm = CREATEOBJECT("FormSigReIpr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Mailing" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Mailing:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREIPS - Abre formulario de Impressao de Etiquetas - Mala Direta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREIPS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREIPS")
        loForm = CREATEOBJECT("FormSIGREIPS")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Etiquetas - Mala Direta" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas - Mala Direta:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrelcl - Abre formulario de Relatorio de Clientes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrelcl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrelcl")
        loForm = CREATEOBJECT("Formsigrelcl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o de Clientes" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Rela" + CHR(231) + CHR(227) + "o de Clientes:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIr1 - Abre formulario de Relatorio de Balanco de Inventario
* Consulta o balanco mais recente da empresa; solicita numero manualmente se
* nao houver registro em SigCdBal.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIr1()
    LOCAL loForm, loException, loc_nNumBal, loc_nResult, lcEmpr, loc_cInput
    loc_nNumBal = 0

    TRY
        lcEmpr = go_4c_Sistema.cCodEmpresa
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT MAX(Codigos) AS UltBal FROM SigCdBal WHERE Emps = ?lcEmpr", ;
            "cursor_4c_sigreir1_bal")
        IF loc_nResult > 0 AND USED("cursor_4c_sigreir1_bal")
            SELECT cursor_4c_sigreir1_bal
            GO TOP
            IF !EOF() AND !ISNULL(cursor_4c_sigreir1_bal.UltBal)
                loc_nNumBal = cursor_4c_sigreir1_bal.UltBal
            ENDIF
            USE IN cursor_4c_sigreir1_bal
        ENDIF
    CATCH TO loException
        MsgErro(loException.Message, "Erro")
    ENDTRY

    IF loc_nNumBal <= 0
        loc_cInput = INPUTBOX("Informe o n" + CHR(250) + "mero do Balan" + CHR(231) + "o:", ;
            "Balan" + CHR(231) + "o de Invent" + CHR(225) + "rio", "")
        IF EMPTY(loc_cInput)
            RETURN
        ENDIF
        loc_nNumBal = VAL(loc_cInput)
        IF loc_nNumBal <= 0
            RETURN
        ENDIF
    ENDIF

    TRY
        GarantirClasse("FormSigReIr1")
        loForm = CREATEOBJECT("FormSigReIr1", loc_nNumBal)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Balan" + CHR(231) + ;
                "o de Invent" + CHR(225) + "rio" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Balan" + CHR(231) + ;
                     "o de Invent" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigpdmp7 - Abre formulario de Movimentacao por Funcionario
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigpdmp7()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigpdmp7")
        loForm = CREATEOBJECT("Formsigpdmp7")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPdMpf - Abre form de filtro de Movimentacoes de Producao por Funcionario
* O form de filtro coleta periodo/operacao/grupo/conta e abre FormSigPdMp7 com resultados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPdMpf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPdMpf")
        loForm = CREATEOBJECT("FormSigPdMpf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Movimenta" + CHR(231) + ;
                        CHR(227) + "o por Funcion" + CHR(225) + "rio" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + ;
                     CHR(227) + "o por Funcion" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGPDPNS - Abre formulario de Consulta de Pendentes
* NOTA: Form requer chave de sessao (pKey). Chamado sem parametro do menu,
*       exibe form vazio; uso tipico e via chamada programatica com pKey.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPDPNS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPDPNS")
        loForm = CREATEOBJECT("FormSIGPDPNS", "")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pendentes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrAop - Abre formulario de Alteracao de Quantidade da O.P.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrAop()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrAop")
        loForm = CREATEOBJECT("FormSigPrAop")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Quantidade da O.P." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Quantidade da O.P.:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrApr - Abre formulario de Reajuste de Precificacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrApr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrApr")
        loForm = CREATEOBJECT("FormSigPrApr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Reajuste de Precifica" + CHR(231) + CHR(227) + "o." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Reajuste de Precifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrCcc - Abre formulario de Recalculo de Saldos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCcc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrCcc")
        loForm = CREATEOBJECT("FormSigPrCcc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrCcp - Abre formulario de Recalculo de Precos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCcp()
    LOCAL loc_oForm, loc_oErro
    TRY
        GarantirClasse("Formsigprccp")
        loc_oForm = CREATEOBJECT("Formsigprccp")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os.", "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os: " + loc_oErro.Message, "Erro")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRCCR - Abre formulario de impressao de Produtos com Preco Alterado
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRCCR()
    LOCAL loc_oForm, loc_oErro
    TRY
        GarantirClasse("FormSIGPRCCR")
        loc_oForm = CREATEOBJECT("FormSIGPRCCR")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + ;
                    "o de Produtos com Pre" + CHR(231) + "os alterados." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Impress" + CHR(227) + "o de Produtos com Pre" + CHR(231) + ;
                "os alterados:" + CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVDOC - Abre Emissao do Documento (faixa de Nota Fiscal)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVDOC()
    LOCAL loc_oForm, loc_oErro

    TRY
        GarantirClasse("FormSIGMVDOC")
        loc_oForm = CREATEOBJECT("FormSIGMVDOC")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Emiss" + CHR(227) + ;
                    "o do Documento." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Emiss" + CHR(227) + "o do Documento:" + CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrCfn - Abre calculadora de Calculo de Juros
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCfn()
    LOCAL loc_oForm, loc_oErro

    TRY
        GarantirClasse("FormSigPrCfn")
        loc_oForm = CREATEOBJECT("FormSigPrCfn")

        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de C" + CHR(225) + ;
                    "lculo de Juros." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF

    CATCH TO loc_oErro
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir C" + CHR(225) + "lculo de Juros:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loc_oErro.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                     "Procedure: " + loc_oErro.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGPRCNB - Abre formulario de Geracao de Arquivos CNAB Cobranca
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRCNB()
    LOCAL loc_oForm, loc_oErro
    TRY
        GarantirClasse("FormSIGPRCNB")
        loc_oForm = CREATEOBJECT("FormSIGPRCNB")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + ;
                    CHR(227) + "o CNAB Cobran" + CHR(231) + "a." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Gera" + CHR(231) + CHR(227) + "o CNAB Cobran" + CHR(231) + "a:" + ;
                CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprcom - Abre formulario de Estoque Maximo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprcom()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprcom")
        loForm = CREATEOBJECT("Formsigprcom")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Estoque M" + CHR(225) + "ximo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Estoque M" + CHR(225) + "ximo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprcpd - Abre formulario de Capacidade Produtiva
* Nota: este form recebe parametros (fase, unidade, data, codigo) quando chamado
* de telas de planejamento. Sem parametros, abre com data corrente e codigo 0.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprcpd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprcpd")
        loForm = CREATEOBJECT("Formsigprcpd", "", "", DATE(), 0)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Capacidade Produtiva" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Capacidade Produtiva:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprdis - Abre formulario de Distribuicao de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprdis()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprdis")
        loForm = CREATEOBJECT("Formsigprdis")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrCtr - Abre formulario de Controle de Movimentacoes por XML
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCtr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrCtr")
        loForm = CREATEOBJECT("FormSigPrCtr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Controle de Movimenta" + CHR(231) + CHR(227) + "o por XML" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Controle de Movimenta" + CHR(231) + CHR(227) + "o por XML:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrDsc - Abre formulario de Montagem de Descricao de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrDsc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrDsc")
        loForm = CREATEOBJECT("FormSigPrDsc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Montagem de Descri" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Montagem de Descri" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigpres2 - Abre formulario de Pressupostos (consulta movimentos)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigpres2()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigpres2")
        loForm = CREATEOBJECT("Formsigpres2")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formsigpres2" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pressupostos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPREST - Abre utilitario de geracao de estrutura de arquivos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPREST()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPREST")
        loForm = CREATEOBJECT("FormSIGPREST")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gerar Estrutura" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gerar Estrutura:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrFem - Abre formulario de Analise de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrFem()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrFem")
        loForm = CREATEOBJECT("FormSigPrFem")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrEtq - Abre formulario de Impressao de Etiquetas Selecionadas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrEtq()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrEtq")
        loForm = CREATEOBJECT("FormSigPrEtq")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Etiquetas Selecionadas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas Selecionadas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGlo - Abre formulario de Processamento de O.P.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGlo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGlo")
        loForm = CREATEOBJECT("FormSigPrGlo")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de O.P." + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento de O.P.:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGloT - Abre formulario de Processamento Global por Tipo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGloT()
    LOCAL loForm, loException

    TRY
        *-- par_pTipo=.T. habilita selecao de Tipo de OP (cnt_4c_TipoOp ativo)
        GarantirClasse("FormSigPrGloT")
        loForm = CREATEOBJECT("FormSigPrGloT", .F., .F., .F., .T.)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento Global por Tipo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento Global por Tipo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGlx - Abre formulario de Previa da Globalizacao / Reserva Automatica
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGlx()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGlx")
        loForm = CREATEOBJECT("FormSigPrGlx")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrCtc - Abre formulario de Cotacoes por Operacoes (standalone)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCtc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrCtc")
        loForm = CREATEOBJECT("FormSigPrCtc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprema - Abre formulario de Processamento e Geracao de Email
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprema()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprema")
        loForm = CREATEOBJECT("Formsigprema", "", .F.)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento e Gera" + CHR(231) + CHR(227) + "o de Email" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento e Gera" + CHR(231) + CHR(227) + "o de Email:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprenv - Abre formulario de Impressao de Etiquetas de Envelopes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprenv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprenv")
        loForm = CREATEOBJECT("Formsigprenv")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Etiquetas de Envelopes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas de Envelopes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrEs1 - Abre formulario Posicao Por Movimentacao (SigPrEs1)
*   Form OPERACIONAL: apresenta filtros, executa consulta em SigMvCab e
*   abre SigPrEs2 com os resultados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrEs1()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrEs1")
        loForm = CREATEOBJECT("FormSigPrEs1")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Posi" + CHR(231) + CHR(227) + ;
                "o Por Movimenta" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o Por Movimenta" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprftp - Abre formulario de Transferencia e Recebimento FTP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprftp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprftp")
        loForm = CREATEOBJECT("Formsigprftp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Transfer" + CHR(234) + ;
                        "ncia e Recebimento FTP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Transfer" + CHR(234) + "ncia e Recebimento FTP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGf1 - Abre formulario de Falha x Recuperacao por Mes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGf1()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGf1")
        loForm = CREATEOBJECT("FormSigPrGf1")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Falha x Recupera" + ;
                        CHR(231) + CHR(227) + "o por M" + CHR(234) + "s" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Falha x Recupera" + CHR(231) + CHR(227) + "o por M" + CHR(234) + "s:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGmi - Abre formulario de Geracao de Pedido de Estoque Minimo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGmi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGmi")
        loForm = CREATEOBJECT("FormSigPrGmi")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o de Pedido de Estoque M" + CHR(237) + "nimo" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Gera" + CHR(231) + CHR(227) + "o de Pedido de Estoque M" + CHR(237) + "nimo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrIbb - Abre formulario de Impressao de Boleto Bancario
* Nota: Para uso via menu, abre sem EmpDopNum (form mostra sem dados).
* O uso normal eh via chamada direta de outro form passando EmpDopNum.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrIbb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrIbb")
        loForm = CREATEOBJECT("FormSigPrIbb")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + ;
                        "o de Boleto Banc" + CHR(225) + "rio" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprico - Abre formulario de Mapa Visual do Sistema
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprico()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprico")
        loForm = CREATEOBJECT("Formsigprico")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Mapa Visual do Sistema" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Mapa Visual do Sistema:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrIct - Abre formulario de Integracao Contabil
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrIct()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrIct")
        loForm = CREATEOBJECT("FormSigPrIct")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprila - Abre formulario de Importacao de Planilha
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprila()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprila")
        loForm = CREATEOBJECT("Formsigprila")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Planilha" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Planilha:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprima - Abre formulario de Importacao de Imagens de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprima()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprima")
        loForm = CREATEOBJECT("Formsigprima")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Imagens de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Imagens de Produtos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRIMP - Abre formulario de Importacao de Movimentacao de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRIMP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRIMP")
        loForm = CREATEOBJECT("FormSIGPRIMP")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Movimenta" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Movimenta" + CHR(231) + CHR(227) + "o de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRINT - Abre formulario de Cadastro de Instrucoes de Impressao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRINT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRINT")
        loForm = CREATEOBJECT("FormSIGPRINT")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Instru" + CHR(231) + CHR(245) + "es de Impress" + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Instru" + CHR(231) + CHR(245) + "es de Impress" + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrItb - Abre formulario de Integracao Contabil Total
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrItb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrItb")
        loForm = CREATEOBJECT("FormSigPrItb")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil Total" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil Total:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRLNC - Abre formulario de Cadastro de Lancamentos de C/C
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRLNC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRLNC")
        loForm = CREATEOBJECT("FormSIGPRLNC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Lan" + CHR(231) + "amentos de C/C" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Lan" + CHR(231) + "amentos de C/C:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrMdc - Abre formulario de Muda Conta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrMdc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrMdc")
        loForm = CREATEOBJECT("FormSigPrMdc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Conta" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Conta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprmdp - Abre formulario de Substituicao de Referencias de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprmdp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprmdp")
        loForm = CREATEOBJECT("Formsigprmdp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Substitui" + CHR(231) + CHR(227) + "o de Refer" + CHR(234) + "ncias de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Substitui" + CHR(231) + CHR(227) + "o de Refer" + CHR(234) + "ncias de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRMEI - Abre formulario de Integracao SIS E-Commerce
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRMEI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRMEI")
        loForm = CREATEOBJECT("FormSIGPRMEI")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o SIS E-Commerce" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o SIS E-Commerce:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrMlu - Abre formulario de Unificacao de Mala Direta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrMlu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrMlu")
        loForm = CREATEOBJECT("FormSigPrMlu")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Unifica" + CHR(231) + CHR(227) + "o de Mala Direta" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Unifica" + CHR(231) + CHR(227) + "o de Mala Direta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRNSE - Abre formulario de Integracao de NF-e Municipal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRNSE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRNSE")
        loForm = CREATEOBJECT("FormSIGPRNSE")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o de NF-e Municipal" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o de NF-e Municipal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprnfe - Abre formulario de Processamento de NF-e
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprnfe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprnfe")
        loForm = CREATEOBJECT("Formsigprnfe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de NF-e" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Processamento de NF-e:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigproef - Abre formulario de Selecao de Transacao TEF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigproef()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigproef")
        loForm = CREATEOBJECT("Formsigproef")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Transa" + CHR(231) + CHR(227) + "o TEF" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Transa" + CHR(231) + CHR(227) + "o TEF:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrPcp - Abre formulario de Priorizacao de Operacoes para PCP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrPcp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrPcp")
        loForm = CREATEOBJECT("FormSigPrPcp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para PCP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para PCP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrPpc - Abre formulario de Produtos Por Conta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrPpc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrPpc")
        loForm = CREATEOBJECT("FormSigPrPpc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Produtos Por Conta" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Produtos Por Conta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprpre - Abre formulario de Alteracao de Precos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprpre()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprpre")
        loForm = CREATEOBJECT("Formsigprpre")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprrcu - Abre formulario de Recalculo de Custos de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprrcu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprrcu")
        loForm = CREATEOBJECT("Formsigprrcu")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Custos de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Custos de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigPrRet()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrRet")
        loForm = CREATEOBJECT("FormSigPrRet")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Retorno de Estoque/Etiquetas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Retorno de Estoque/Etiquetas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrRss - Abre formulario de Recalculo de Saldos CC (Fila SigOpCls)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrRss()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrRss")
        loForm = CREATEOBJECT("FormSigPrRss")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos CC" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos CC:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprsen - Abre utilitario de Gerar e Enviar Senha do Dia
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprsen()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprsen")
        loForm = CREATEOBJECT("Formsigprsen")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gerar Senha do Dia" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gerar Senha do Dia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRTRF - Abre dialogo de selecao de produtos para ECF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRTRF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRTRF")
        loForm = CREATEOBJECT("FormSIGPRTRF")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRVTX - Abre formulario de Importacao de SKUs via planilha Excel
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRVTX()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRVTX")
        loForm = CREATEOBJECT("FormSIGPRVTX")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + ;
                        CHR(227) + "o de SKUs (VTX)" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + ;
                     CHR(227) + "o de SKUs (VTX):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormACJ - Abre formulario de Cadastro de Acessos de JOB
*------------------------------------------------------------------------------
PROCEDURE AbrirFormACJ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormACJ")
        loForm = CREATEOBJECT("FormACJ")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acessos de JOB" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acessos de JOB:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormccp - Abre Parametrizacao do Recalculo de Precos (SIGCDCCP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormccp()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("Formccp")
        loForm = CREATEOBJECT("Formccp")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Parametriza" + CHR(231) + CHR(227) + "o do Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        MostrarErro("Erro ao abrir formul" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                    "Erro: " + loException.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                    "Procedure: " + loException.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormacu - Abre formulario de Acesso de Usuarios (SIGCDACU)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormacu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formacu")
        loForm = CREATEOBJECT("Formacu")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso de Usu" + CHR(225) + "rios" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso de Usu" + CHR(225) + "rios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormAli - Abre formulario de Cadastro de Alineas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormAli()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormAli")
        loForm = CREATEOBJECT("FormAli")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Al" + CHR(237) + "neas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Al" + CHR(237) + "neas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormARV - Abre formulario de Cadastro de Tipos de Arvore
*------------------------------------------------------------------------------
PROCEDURE AbrirFormARV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormARV")
        loForm = CREATEOBJECT("FormARV")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de " + CHR(193) + "rvore" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de " + CHR(193) + "rvore:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBAL - Abre formulario de Inventario/Balanco de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBAL()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBAL")
        loForm = CREATEOBJECT("FormBAL")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio/Balan" + CHR(231) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio/Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBCC - Abre formulario de Bandeiras de Cartao de Credito
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBCC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBCC")
        loForm = CREATEOBJECT("FormBCC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormBCC" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Bandeiras de Cart" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBch - Abre formulario de Balanco de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBch()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBch")
        loForm = CREATEOBJECT("FormBch")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormBch" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Balan" + CHR(231) + "o de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBlq - Abre formulario de Cadastro de Bloqueios por Periodo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBlq()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBlq")
        loForm = CREATEOBJECT("FormBlq")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormBlq" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Bloqueios por Per" + CHR(237) + "odo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCAD - Abre formulario de Cadastros Gerais (SIGCDCAD)
* Formulario parametrizado: passar par_cTipoCads para filtrar por tipo.
* Sem parametros, abre em modo generico (Buscar mostrara aviso).
* Uso programatico: AbrirFormCAD("CARGO", 10) ou AbrirFormCAD("APONTAMTO")
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCAD(par_cTipoCads, par_nMaxCodCads)
    LOCAL loForm, loException
    LOCAL loc_cTipo, loc_nMaxCod
    loc_cTipo   = IIF(VARTYPE(par_cTipoCads)   = "C", par_cTipoCads,   "")
    loc_nMaxCod = IIF(VARTYPE(par_nMaxCodCads) = "N", par_nMaxCodCads, 20)

    TRY
        GarantirClasse("FormCAD")
        loForm = CREATEOBJECT("FormCAD", loc_cTipo, loc_nMaxCod)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cadastros Gerais" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cadastros Gerais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCAF - Abre formulario de Cancelamento de OP da Fundicao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCAF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCAF")
        loForm = CREATEOBJECT("FormCAF")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cancelamento de OP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cancelamento de OP da Fundi" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCtg - Abre formulario de cadastro de Categorias (SigCdCtg)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCtg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCtg")
        loForm = CREATEOBJECT("FormCtg")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Categorias" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Categorias:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCat - Abre formulario de cadastro de Categorias de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCat()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCat")
        loForm = CREATEOBJECT("FormCat")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Categorias de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Categorias de Produto:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCCJ - Abre formulario de Calculo de Juros
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCCJ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCCJ")
        loForm = CREATEOBJECT("FormCCJ")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de C" + CHR(225) + ;
                        "lculo de Juros" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de C" + CHR(225) + ;
                     "lculo de Juros:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCco - Abre formulario de cadastro de Classificacao de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCco()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCco")
        loForm = CREATEOBJECT("FormCco")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + ;
                CHR(231) + CHR(227) + "o de Contas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classifica" + ;
                     CHR(231) + CHR(227) + "o de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCec - Abre formulario de cadastro de Acesso a Consulta Generica
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCec")
        loForm = CREATEOBJECT("FormCec")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso a Consulta Gen" + CHR(233) + "rica" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso a Consulta Gen" + CHR(233) + "rica:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCeg - Abre formulario de Cadastro de Prioridade de Estoque/Globalizacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCeg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCeg")
        loForm = CREATEOBJECT("FormCeg")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Prioridade de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Prioridade de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCEP - Abre formulario de cadastro de CEP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCEP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCEP")
        loForm = CREATEOBJECT("FormCEP")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de CEP" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de CEP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCES - Abre formulario de cadastro de Classificacao de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCES()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCES")
        loForm = CREATEOBJECT("FormCES")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + "o de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCfb - Abre formulario de Configuracao de Boletos Bancarios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCfb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCfb")
        loForm = CREATEOBJECT("FormCfb")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Configura" + CHR(231) + CHR(227) + "o de Boletos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Configura" + CHR(231) + CHR(227) + "o de Boletos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcfi - Abre formulario de ICMS Cupom Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcfi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcfi")
        loForm = CREATEOBJECT("Formcfi")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de ICMS - Cupom Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de ICMS - Cupom Fiscal:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormche - Abre formulario de Carteira de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormche()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formche")
        loForm = CREATEOBJECT("Formche")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Carteira de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Carteira de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCHM - Abre formulario de Configuracao do Cheque Matricial
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCHM()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCHM")
        loForm = CREATEOBJECT("FormCHM")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Configura" + ;
                        CHR(231) + CHR(227) + "o do Cheque Matricial" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Configura" + CHR(231) + CHR(227) + ;
                     "o do Cheque Matricial:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCla - Abre formulario de Cadastro de Classificacao de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCla()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCla")
        loForm = CREATEOBJECT("FormCla")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + ;
                        CHR(231) + CHR(227) + "o de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Classifica" + CHR(231) + CHR(227) + ;
                     "o de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCLC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCLC")
        loForm = CREATEOBJECT("FormCLC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Comparativos Entre Locais" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Comparativos Entre Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormClf - Abre formulario de cadastro de Classificacao Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormClf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormClf")
        loForm = CREATEOBJECT("FormClf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + ;
                        CHR(231) + CHR(227) + "o Fiscal" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Classifica" + CHR(231) + CHR(227) + ;
                     "o Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcmp - Abre formulario de Cadastro de Compra Para
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcmp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcmp")
        loForm = CREATEOBJECT("Formcmp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Compra Para" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Compra Para:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCliente()
    *==========================================================================
    * ATENCAO: o Show() fica FORA do TRY. Nao mexer sem ler isto. (Erro163_Aba1_2)
    *
    * O FormCliente eh modal (WindowType = 1), entao Show() BLOQUEIA: a tela
    * inteira - cada Valid, cada Click do clsconta - vive dentro da chamada.
    * Com o Show() DENTRO do TRY, todo esse tempo estava dentro do bloco, e em
    * VFP9 o TRY/CATCH tem PRECEDENCIA sobre ON ERROR em qualquer ponto da pilha.
    * Consequencia medida em 18/09/2026:
    *   - erro no p-code do clsconta (GetEstado.Valid, campo UF)
    *   - o ON ERROR de utils\RegistrarErroLegado.prg era IGNORADO -> nada no log
    *   - o fluxo saltava para o CATCH, abandonando o TRY
    *   - loForm eh LOCAL: a referencia caia e o form era DESTRUIDO
    *   - Destroy SEM QueryUnload (queda de referencia, nao Release)
    *   - o menu sobrevivia, porque o READ EVENTS esta acima
    * Para o usuario: "a tela de cadastro fecha sozinha e o menu continua".
    * Confirmado pelo rastro TrilhaUF.log: "ENTROU no UF" seguido direto de
    * "DESTROY do form", sem "SAIU do UF" e sem "QUERYUNLOAD".
    *
    * Com o Show() FORA do TRY, erro no p-code legado passa a cair no ON ERROR
    * que o FormCliente.Init instala: fica registrado em
    * projeto\app\start\ErroLegado.log e a execucao CONTINUA - a tela nao morre
    * mais e o usuario nao perde o que digitou.
    *
    * O TRY continua cobrindo a CRIACAO do form, que eh onde faz sentido abortar.
    *==========================================================================
    LOCAL loForm, loException, lcMensagem

    loForm = .NULL.

    TRY
        *-- Abrir para novo cadastro de cliente (INSERIR mode)
        *-- pCpf="", pGrupo="" (auto-detectado de crSigCdPam), pCep=0,
        *-- pVal=.F., pCli="" (novo), pcTpBloqCar="0", pcMudaCpfCgc="0"
        GarantirClasse("FormCliente")
        loForm = CREATEOBJECT("FormCliente", "", "", 0, .F., "", "0", "0")
    CATCH TO loException
        lcMensagem = "Erro ao abrir Cadastro de Cliente:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        *-- Grava ANTES de exibir: se o dialog nao aparecer, o rastro fica
        IF TYPE("gc_4c_CaminhoBase") = "C"
            STRTOFILE("[" + TTOC(DATETIME()) + "] AbrirFormCliente CATCH: " + ;
                      loException.Message + "  (linha " + TRANSFORM(loException.LineNo) + ;
                      ", proc " + loException.Procedure + ")" + CHR(13) + CHR(10), ;
                      ADDBS(gc_4c_CaminhoBase) + "ErroLegado.log", 1)
        ENDIF
        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- FORA do TRY de proposito - ver o bloco de comentario acima
        loForm.Show()
    ENDIF
ENDPROC

PROCEDURE AbrirFormcnl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcnl")
        loForm = CREATEOBJECT("Formcnl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Contagem por Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Contagem por Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCNF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCNF")
        loForm = CREATEOBJECT("FormCNF")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Corre" + CHR(231) + CHR(227) + "o de Notas Fiscais" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Corre" + CHR(231) + CHR(227) + "o de Notas Fiscais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCNQ - Abre formulario de cadastro de Conquilhas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCNQ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCNQ")
        loForm = CREATEOBJECT("FormCNQ")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Conquilhas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Conquilhas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCOC - Abre formulario de cadastro de Ocorrencias de Titulos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCOC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCOC")
        loForm = CREATEOBJECT("FormCOC")     && SIGCDCOC (abria a FormOCO = SIGCDOCO por engano)

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + "ncias de T" + CHR(237) + "tulos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Ocorr" + CHR(234) + "ncias de T" + CHR(237) + "tulos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCol - Abre formulario de cadastro de Grupos de Venda
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCol()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCol")
        loForm = CREATEOBJECT("FormCol")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Grupos de Venda" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos de Venda:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCOM - Abre o formulario de Cadastro de Comissoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCOM()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCOM")
        loForm = CREATEOBJECT("FormCOM")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Comiss" + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show(1)   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCRC - Abre formulario de cadastro de Caracteristicas de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCRC()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCRC")
        loForm = CREATEOBJECT("FormCRC")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrf - Abre formulario de Contagem de Referencia
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrf()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrf")
        loForm = CREATEOBJECT("Formcrf")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Contagem de Refer" + CHR(234) + "ncia" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Contagem de Refer" + CHR(234) + "ncia:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrp - Abre formulario de Caracteristicas de Produtos (nTipo=0)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrp()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrp")
        loForm = CREATEOBJECT("Formcrp", 0)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Produtos" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrpContas - Abre formulario de Caracteristicas de Contas (nTipo=1, SigCrRaP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrpContas()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrp")
        loForm = CREATEOBJECT("Formcrp", 1)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas (CRP)" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas (CRP):" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrpMovim - Abre formulario de Caracteristicas de Movimentacoes (nTipo=2)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrpMovim()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrp")
        loForm = CREATEOBJECT("Formcrp", 2)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCrt - Abre formulario de cadastro de Retrabalhos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCrt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCrt")
        loForm = CREATEOBJECT("FormCrt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Retrabalhos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Retrabalhos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCsi - Abre formulario de cadastro de Categoria do Site
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCsi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCsi")
        loForm = CREATEOBJECT("FormCsi")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Categoria do Site" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Categoria do Site:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCst - Abre formulario de cadastro de Constantes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCst()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCst")
        loForm = CREATEOBJECT("FormCst")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Constantes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Constantes:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCTA()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCTA")
        loForm = CREATEOBJECT("FormCTA")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cadastro de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCVE - Abre o formulario de Cadastro de Comissoes de Vendedores por Cargos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCVE()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCVE")
        loForm = CREATEOBJECT("FormCVE")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Comiss" + CHR(245) + "es por Cargo:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show(1)   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCVI - Abre o formulario de Cadastro de Comissoes de Vendedores Individuais
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCVI()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCVI")
        loForm = CREATEOBJECT("FormCVI")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormCVI" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Comiss" + CHR(245) + "es Individuais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDES - Abre formulario de cadastro de Cotas de Desconto por Periodo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDES()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDES")
        loForm = CREATEOBJECT("FormDES")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormDES" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cotas de Desconto:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDIC - Abre formulario de cadastro de Dicionario de Idiomas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDIC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDIC")
        loForm = CREATEOBJECT("FormDIC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormDIC" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Dicion" + CHR(225) + "rio de Idiomas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDmo - Abre formulario de Desmontagem de Produtos (SIGCDDMO)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDmo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDmo")
        loForm = CREATEOBJECT("FormDmo")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Desmontagem de Produtos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Desmontagem de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDpi - Abre formulario de Cadastro de Departamentos do Site
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDpi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDpi")
        loForm = CREATEOBJECT("FormDpi")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Departamentos do Site" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Departamentos do Site:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDrs - Abre formulario de Fichas Tecnicas (SigCdDrs)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDrs()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDrs")
        loForm = CREATEOBJECT("FormDrs")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fichas T" + CHR(233) + "cnicas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fichas T" + CHR(233) + "cnicas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDsp - Abre formulario de cadastro de Disponibilidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDsp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDsp")
        loForm = CREATEOBJECT("FormDsp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Disponibilidades" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Disponibilidades:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDup - Abre formulario de cadastro de Series de Duplicatas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDup()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDup")
        loForm = CREATEOBJECT("FormDup")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de S" + CHR(233) + "ries de Duplicatas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de S" + CHR(233) + "ries de Duplicatas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormema - Abre formulario de cadastro de Email
*------------------------------------------------------------------------------
PROCEDURE AbrirFormema()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formema")
        loForm = CREATEOBJECT("Formema")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Email" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Email:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEmb - Abre formulario de cadastro de Embalagens
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEmb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEmb")
        loForm = CREATEOBJECT("FormEmb")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Embalagens" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Embalagens:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEmn - Abre formulario de Estoque Alvo (Minimo por Produto/Empresa)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEmn()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEmn")
        loForm = CREATEOBJECT("FormEmn")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Estoque Alvo" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Estoque Alvo:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormemp - Abre formulario de Cadastro de Empresas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormemp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formemp")
        loForm = CREATEOBJECT("Formemp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Empresas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Empresas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormENR - Abre formulario de cadastro de Enderecos (SIGCDENR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormENR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormENR")
        loForm = CREATEOBJECT("FormENR")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormENR", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormENR:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormepd - Abre formulario de Finalizacao Antecipada
*------------------------------------------------------------------------------
PROCEDURE AbrirFormepd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formepd")
        loForm = CREATEOBJECT("Formepd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario Formepd", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario Formepd:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEsp - Abre formulario de cadastro de Especies
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEsp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEsp")
        loForm = CREATEOBJECT("FormEsp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormEsp", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormEsp:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEVE - Abre formulario de cadastro de Eventos (SIGCDEVE)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEVE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEVE")
        loForm = CREATEOBJECT("FormEVE")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormEVE", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormEVE:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEvt - Abre formulario de cadastro de Eventos (SIGCDEVT)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEvt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEvt")
        loForm = CREATEOBJECT("FormEvt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormEvt", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormEvt:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFap - Abre formulario de cadastro de Envio para Recuperacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFap()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFap")
        loForm = CREATEOBJECT("FormFap")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFap" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Envio para Recupera" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFBI - Abre formulario de cadastro de Fabricacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFBI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFBI")
        loForm = CREATEOBJECT("FormFBI")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFBI" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fabrica" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFct - Abre formulario de cadastro de Ficha Tecnica
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFct()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFct")
        loForm = CREATEOBJECT("FormFct")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFct" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ficha T" + ;
                     CHR(233) + "cnica:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormFea()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFea")
        loForm = CREATEOBJECT("FormFea")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFea" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fechamento de Balan" + ;
                     CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFNF - Abre formulario de cadastro de Finalizadoras nao Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFNF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFNF")
        loForm = CREATEOBJECT("FormFNF")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Finalizadoras n" + CHR(227) + "o Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Finalizadoras n" + CHR(227) + "o Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFTF - Abre formulario de cadastro de Finalizadoras (Tef)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFTF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFTF")
        loForm = CREATEOBJECT("FormFTF")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Finalizadoras (Tef)" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Finalizadoras (Tef):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFti - Abre formulario de cadastro de Feitios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFti()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFti")
        loForm = CREATEOBJECT("FormFti")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Feitios" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Feitios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFUN - Abre formulario de Cadastro de Fundicoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFUN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFUN")
        loForm = CREATEOBJECT("FormFUN")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fundi" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Fundi" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormfnl - Abre formulario de Tabela de Finalizacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormfnl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formfnl")
        loForm = CREATEOBJECT("Formfnl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario Formfnl", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario Formfnl:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFornecedor - Abre formulario de Cadastro de Formas de Pagamento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFornecedor()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFornecedor")
        loForm = CREATEOBJECT("FormFornecedor")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormFornecedor", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormFornecedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFpg - Abre formulario de Cadastro Financeiro de Pagamentos (SigCdPag)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFpg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFpg")
        loForm = CREATEOBJECT("FormFpg")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFpg" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos de Pagamento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFpo - Abre formulario de Condicao de Pagamento Por Operacao
* Nota: this_cDopes deve ser definido antes de Show() para carregar dados.
* Quando aberto via menu, exibe grade vazia (aguarda interacao do usuario).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFpo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFpo")
        loForm = CREATEOBJECT("FormFpo")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFpo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario de Condi" + CHR(231) + CHR(245) + ;
                     "es de Pagamento Por Opera" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFpr - Abre formulario de cadastro de Modelos de Produtos (SigCdFip)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFpr")
        loForm = CREATEOBJECT("FormFpr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFpr" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Modelos de Produtos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFre - Abre formulario de cadastro de Fretes x Cidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFre()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFre")
        loForm = CREATEOBJECT("FormFre")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFre" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fretes x Cidades:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormgem - Abre formulario de cadastro de Grupo Empresarial
*------------------------------------------------------------------------------
PROCEDURE AbrirFormgem()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formgem")
        loForm = CREATEOBJECT("Formgem")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formgem" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupo Empresarial:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormgpd - Abre formulario de cadastro de Grupo de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormgpd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormGpd")
        loForm = CREATEOBJECT("FormGpd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormGpd" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupo de Produto:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormgpr - Abre formulario de cadastro de Grande Grupo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormgpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formgpr")
        loForm = CREATEOBJECT("Formgpr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formgpr" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grande Grupo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormGr1 - Abre formulario de Geracao de Grupos de Acesso
*------------------------------------------------------------------------------
PROCEDURE AbrirFormGr1()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormGr1")
        loForm = CREATEOBJECT("FormGr1")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o de Grupos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o de Grupos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormHOR - Abre FormHOR (Carga Horaria) apos selecao de Fase/Setor e UniPrdt
*------------------------------------------------------------------------------
PROCEDURE AbrirFormHOR()
    LOCAL loc_oForm, loc_oErro
    LOCAL loc_cSetors, loc_cUniPrdts, loc_oLookup

    TRY
        *-- 1. Seleciona Fase/Setor via SigCdGcr (codigos, descrs)
        loc_cSetors = ""
        GarantirClasse("FormBuscaAuxiliar")
        loc_oLookup = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            "SigCdGcr", "cursor_4c_BuscaGcr", "codigos", "", ;
            "Selecione a Fase/Setor")

        IF VARTYPE(loc_oLookup) = "O" AND !ISNULL(loc_oLookup)
            loc_oLookup.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
            loc_oLookup.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
            loc_oLookup.Show(1)

            IF loc_oLookup.this_lSelecionou AND USED("cursor_4c_BuscaGcr")
                loc_cSetors = ALLTRIM(cursor_4c_BuscaGcr.codigos)
            ENDIF

            loc_oLookup = .NULL.

            IF USED("cursor_4c_BuscaGcr")
                USE IN cursor_4c_BuscaGcr
            ENDIF
        ENDIF

        IF !EMPTY(loc_cSetors)
            *-- 2. Seleciona Unidade Produtiva via SigCdUpd (uniprdts)
            GarantirClasse("FormBuscaAuxiliar")
            loc_oLookup = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdUpd", "cursor_4c_BuscaUpd", "uniprdts", "", ;
                "Selecione a Unidade Produtiva")

            IF VARTYPE(loc_oLookup) = "O" AND !ISNULL(loc_oLookup)
                loc_oLookup.mAddColuna("uniprdts", "", "Unidade Produtiva")
                loc_oLookup.Show(1)

                IF loc_oLookup.this_lSelecionou AND USED("cursor_4c_BuscaUpd")
                    loc_cUniPrdts = ALLTRIM(cursor_4c_BuscaUpd.uniprdts)
                ENDIF

                loc_oLookup = .NULL.

                IF USED("cursor_4c_BuscaUpd")
                    USE IN cursor_4c_BuscaUpd
                ENDIF
            ENDIF

            IF !EMPTY(loc_cUniPrdts)
                *-- 3. Cria o FormHOR com os parametros selecionados.
                *--    O Show() dele fica FORA do TRY - ver o bloco no fim.
                GarantirClasse("FormHOR")
                loc_oForm = CREATEOBJECT("FormHOR", loc_cSetors, loc_cUniPrdts)
                IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
                    MsgErro("Erro ao criar formul" + CHR(225) + "rio de Carga Hor" + CHR(225) + "ria." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
                ENDIF
            ENDIF
        ENDIF
    CATCH TO loc_oErro
        LOCAL lcMsg
        lcMsg = "Erro ao abrir Carga Hor" + CHR(225) + "ria:" + CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
        MsgErro(lcMsg, "Erro Detalhado")
        loc_oForm = .NULL.
    ENDTRY

    *-- Regra #29: so o Show() da tela de TRABALHO sai do TRY. Os dois
    *-- loc_oLookup.Show(1) acima continuam dentro dele de proposito: sao
    *-- pickers curtos do fluxo de selecao, e erro ali DEVE abortar a abertura
    *-- inteira - que eh justamente o que o CATCH faz.
    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICD - Abre form de Duplicacao dos Tipo de Tributacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormICD")
        loForm = CREATEOBJECT("FormICD")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Duplica" + CHR(231) + CHR(227) + "o de Tipo de Tributa" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Duplica" + CHR(231) + CHR(227) + "o de Tipo de Tributa" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICM - Abre formulario de Cadastro de Indices de Comissao (SigCdCmi)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICM()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormICM")
        loc_oForm = CREATEOBJECT("FormICM")
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "ndices de Comiss" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICN - Abre formulario de Icones de Acesso (SigCdPrg)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICN()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormICN")
        loc_oForm = CREATEOBJECT("FormICN")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "cones de Acesso" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "cones de Acesso:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICO - Abre formulario de Cadastro de Icones (SigSyIco)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICO()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormICO")
        loc_oForm = CREATEOBJECT("FormICO")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "cones" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "cones:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormIct - Abre formulario de Tipo de Tributacao do ICMS (SigPrTri)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormIct()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormIct")
        loc_oForm = CREATEOBJECT("FormIct")
        IF !INLIST(VARTYPE(loc_oForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipo de Tributa" + ;
                CHR(231) + CHR(227) + "o do ICMS" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipo de Tributa" + ;
                        CHR(231) + CHR(227) + "o do ICMS:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormImp - Abre formulario de cadastro de Impressoras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormImp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormImp")
        loForm = CREATEOBJECT("FormImp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormImp" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impressoras:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormInf - Abre formulario de Cadastro de Informacoes Complementares
*------------------------------------------------------------------------------
PROCEDURE AbrirFormInf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormInf")
        loForm = CREATEOBJECT("FormInf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormInf" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Informa" + ;
                     CHR(231) + CHR(245) + "es Complementares:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormint - Abre formulario Tratamento de Inventario (SIGCDINT)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormint()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formint")
        loForm = CREATEOBJECT("Formint")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Tratamento de Invent" + CHR(225) + "rio" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Tratamento de Invent" + CHR(225) + "rio:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormJrn - Abre formulario Cadastro de Jornadas de Trabalho (SIGCDJRN)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormJrn()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormJrn")
        loForm = CREATEOBJECT("FormJrn")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Jornadas de Trabalho" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Jornadas de Trabalho:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormJUS - Abre formulario de Cadastro de Justificativas do Retrabalho
* Standalone: abre sem filtro de retrabalho (mostra todas as justificativas)
* Chamada com parametros: CREATEOBJECT("FormJUS", oFormPai, "TIPO")
*------------------------------------------------------------------------------
PROCEDURE AbrirFormJUS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormJUS")
        loForm = CREATEOBJECT("FormJUS")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Justificativas do Retrabalho" + ;
                        CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Justificativas do Retrabalho:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormlch - Abre formulario de Lote de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormlch()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formlch")
        loForm = CREATEOBJECT("Formlch")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formlch" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Lote de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormlct - Abre formulario de Cadastro de Lancamentos (SigCdLct)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormlct()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formlct")
        loForm = CREATEOBJECT("Formlct")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formlct" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Lan" + CHR(231) + "amentos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLGR - Abre formulario de Dados Gerenciais Fiscais (SIGCDLGR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLGR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLGR")
        loForm = CREATEOBJECT("FormLGR")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormLGR" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Dados Gerenciais Fiscais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLin - Abre formulario de Cadastro de Linhas de Producao (SIGCDLIN)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLin()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLin")
        loForm = CREATEOBJECT("FormLin")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormLin" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Linhas de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLOC - Abre formulario de cadastro de Locais
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLOC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLOC")
        loForm = CREATEOBJECT("FormLOC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormLOC" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLpr - Abre formulario de Listas de Precificacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLpr")
        loForm = CREATEOBJECT("FormLpr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormLpr" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Listas de Precifica" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMda - Abre formulario Cadastro de Motivos de Desconto / Acrescimo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMda()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMda")
        loForm = CREATEOBJECT("FormMda")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormMda" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Motivos de Desconto / Acr" + CHR(233) + "scimo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmod - Abre formulario de cadastro de Modalidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmod()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formmod")
        loForm = CREATEOBJECT("Formmod")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario Formmod" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Modalidades:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMoe - Abre formulario de cadastro de Moedas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMoe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMoe")
        loForm = CREATEOBJECT("FormMoe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormMoe" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Moedas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMrc - Abre formulario de Cadastro de Demonstrativos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMrc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMrc")
        loForm = CREATEOBJECT("FormMrc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormMrc" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Demonstrativos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMPD - Abre formulario de Movimentacoes de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMPD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMPD")
        loForm = CREATEOBJECT("FormMPD")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormMPD" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Movimenta" + CHR(231) + CHR(245) + ;
                     "es de Produ" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMPL - Abre formulario de Complementos de Caracteristicas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMPL()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMPL")
        loForm = CREATEOBJECT("FormMPL")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormMPL" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Complementos de Caracter" + CHR(237) + "sticas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmpp - Abre formulario de Complementos de Caracteristicas de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmpp()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmpp")
        loForm = CREATEOBJECT("Formmpp", 0)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                "sticas de Produtos" + CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                     "sticas de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmppContas - Abre formulario de Complementos de Caracteristicas de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmppContas()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmpp")
        loForm = CREATEOBJECT("Formmpp", 1)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                "sticas de Contas" + CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                     "sticas de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmppMovim - Abre formulario de Complementos de Caracteristicas de Movimentacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmppMovim()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmpp")
        loForm = CREATEOBJECT("Formmpp", 2)
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                "sticas de Movimenta" + CHR(231) + CHR(245) + "es" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                     "sticas de Movimenta" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMtp - Abre formulario de Modelos de Trabalho de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMtp()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormMtp")
        loForm = CREATEOBJECT("FormMtp")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Modelos de Trabalho de Produ" + CHR(231) + CHR(227) + "o" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Modelos de Trabalho de Produ" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMtt - Abre formulario de cadastro de Metal/Teor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMtt()
    LOCAL loForm, loException, lcMensagem

    TRY
        GarantirClasse("FormMtt")
        loForm = CREATEOBJECT("FormMtt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Metal/Teor" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Metal/Teor:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMTV - Abre formulario de cadastro de Motivos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMTV()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormMTV")
        loForm = CREATEOBJECT("FormMTV")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Motivos" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Motivos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmtz - Abre formulario de cadastro de Matrizes de Saldos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmtz()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmtz")
        loForm = CREATEOBJECT("Formmtz")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Matrizes de Saldos" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Matrizes de Saldos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMun - Abre formulario de cadastro de Municipios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMun()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormMun")
        loForm = CREATEOBJECT("FormMun")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Munic" + CHR(237) + "pios" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Munic" + CHR(237) + "pios:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormNcf - Abre formulario de cadastro de Nao-Conformidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormNcf()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormNcf")
        loForm = CREATEOBJECT("FormNcf")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(227) + "o-Conformidades" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(227) + "o-Conformidades:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormObs - Abre formulario de cadastro de Observacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormObs()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormObs")
        loForm = CREATEOBJECT("FormObs")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Observa" + CHR(231) + CHR(245) + "es" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Observa" + CHR(231) + CHR(245) + "es:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOcb - Abre formulario de cadastro de Ocorrencias do Balanco
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOcb()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormOcb")
        loForm = CREATEOBJECT("FormOcb")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                "ncias do Balan" + CHR(231) + "o" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                     "ncias do Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOcc - Abre formulario de cadastro de Ocorrencias de Correcao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOcc()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormOcc")
        loForm = CREATEOBJECT("FormOcc")
        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                "ncias de Corre" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                     "ncias de Corre" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOCS - Abre formulario de cadastro de Ocasiao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOCS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOCS")
        loForm = CREATEOBJECT("FormOCS")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOCS" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocasi" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOCO - Abre formulario de Cadastro de Ocorrencias (SIGCDOCO)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOCO()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormOCO")
        loForm = CREATEOBJECT("FormOCO")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + "ncias" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Ocorr" + CHR(234) + "ncias:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC
*------------------------------------------------------------------------------
* AbrirFormOET - Abre formulario de cadastro de Ocorrencias de Etiquetas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOET()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOET")
        loForm = CREATEOBJECT("FormOET")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOET" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocorr" + CHR(234) + "ncias de Etiquetas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOpd - Abre formulario de cadastro de Operacoes de Pedido
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOpd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOpd")
        loForm = CREATEOBJECT("FormOpd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOpd" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + ;
                     CHR(231) + CHR(245) + "es de Pedido:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPAT - Abre formulario de Pedido de Atendimento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPAT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPAT")
        loForm = CREATEOBJECT("FormPAT")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar FormPAT. VARTYPE retornou: " + VARTYPE(loForm), "AbrirFormPAT")
        ENDIF

    CATCH TO loException
        MsgErro(loException.Message + " (Linha:" + TRANSFORM(loException.LineNo) + ")", "AbrirFormPAT")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormROM
    LOCAL loForm
    TRY
        GarantirClasse("FormROM")
        loForm = CREATEOBJECT("FormROM")
        IF VARTYPE(loForm) = "O"
            loForm.Show()
        ELSE
            MsgErro("Erro ao instanciar FormROM. " + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        MsgErro("Erro ao abrir Romaneio XML:" + CHR(13) + CHR(13) + ;
                "Erro: "      + loException.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                "Procedure: " + loException.Procedure, "Erro Detalhado")
    ENDTRY
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormROMRecebimento
    LOCAL loForm
    TRY
        GarantirClasse("FormROM")
        loForm = CREATEOBJECT("FormROM", "R")
        IF VARTYPE(loForm) = "O"
            loForm.Show()
        ELSE
            MsgErro("Erro ao instanciar FormROM (Recebimento). " + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        MsgErro("Erro ao abrir Romaneio Recebimento XML:" + CHR(13) + CHR(13) + ;
                "Erro: "      + loException.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                "Procedure: " + loException.Procedure, "Erro Detalhado")
    ENDTRY
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOps - Abre formulario de Cadastro Simplificado de Operacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOps()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOps")
        loForm = CREATEOBJECT("FormOps")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOps" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + "es Simplificadas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormOpt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOpt")
        loForm = CREATEOBJECT("FormOpt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOpt" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(245) + "es de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOrg - Abre formulario de cadastro de Origens de Mercadoria
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOrg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOrg")
        loForm = CREATEOBJECT("FormOrg")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOrg" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Origens:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOrc - Abre formulario de cadastro de Orcamento/Previsao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOrc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOrc")
        loForm = CREATEOBJECT("FormOrc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOrc" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Or" + CHR(231) + "amento:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormorl - Abre formulario de cadastro de Origem
*------------------------------------------------------------------------------
PROCEDURE AbrirFormorl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formorl")
        loForm = CREATEOBJECT("Formorl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formorl" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Origem:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormOTI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOTI")
        loForm = CREATEOBJECT("FormOTI")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOTI" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + "es de T" + CHR(237) + "tulos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormpaf - Abre formulario de configuracao PAF-ECF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormpaf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formpaf")
        loForm = CREATEOBJECT("Formpaf")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formpaf" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Configura" + CHR(231) + CHR(227) + "o PAF-ECF:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormpag - Abre formulario de Cadastro de Condicoes de Pagamento (SigOpFp)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormpag()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formpag")
        loForm = CREATEOBJECT("Formpag")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formpag" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Condi" + CHR(231) + CHR(245) + ;
                     "es de Pagamento:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPai - Abre formulario de cadastro de Paises
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPai()
    LOCAL loForm, loException
    TRY
        GarantirClasse("FormPai")
        loForm = CREATEOBJECT("FormPai")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPai" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pa" + CHR(237) + "ses:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPcp - Abre formulario de Planejamento e Controle da Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPcp()
    LOCAL loForm, loException
    TRY
        GarantirClasse("FormPcp")
        loForm = CREATEOBJECT("FormPcp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPcp" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de PCP:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormprc - Abre formulario de Movimentacoes Para Copia (SigPcOoP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormprc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formprc")
        loForm = CREATEOBJECT("Formprc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formprc" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(245) + "es Para C" + CHR(243) + "pia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPMC - Abre formulario de Tabela de Promocoes por Periodo (SigCdPmc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPMC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPMC")
        loForm = CREATEOBJECT("FormPMC")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPMC" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Promo" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPrl - Abre formulario de cadastro de Localizacoes (SigPrLcl)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPrl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPrl")
        loForm = CREATEOBJECT("FormPrl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPrl" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Localiza" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPrm - Abre formulario de Cadastro de Promocoes (SigPrPmc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPrm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPrm")
        loForm = CREATEOBJECT("FormPrm")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPrm" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Promo" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRop - Abre formulario de Restricoes Por Operacao (SigCdRpo)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRop()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRop")
        loForm = CREATEOBJECT("FormRop")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MsgErro("Erro ao criar formul" + CHR(225) + "rio FormRop" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Restri" + CHR(231) + CHR(245) + "es Por Opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MsgErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPub - Abre formulario de Cadastro de Publicidade (SigCdFpb)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPub()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPub")
        loForm = CREATEOBJECT("FormPub")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPub" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Publicidade:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRAN - Abre formulario de Registro de Analises (SigInAna)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRAN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRAN")
        loForm = CREATEOBJECT("FormRAN")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRAN" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Registro de An" + CHR(225) + "lises:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRcc - Abre formulario de Rateio de Centros de Custo (SigCdRcc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRcc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRcc")
        loForm = CREATEOBJECT("FormRcc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRcc" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rateio de Centros de Custo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRec - Abre formulario de Cadastro Financeiro de Recebimentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRec")
        loForm = CREATEOBJECT("FormRec")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRec" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Recebimentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormReg - Abre formulario de cadastro de Regioes (SIGCDREG)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormReg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormReg")
        loForm = CREATEOBJECT("FormReg")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formulario FormReg" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario de Regi" + CHR(245) + "es:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormrgr - Abre formulario de Regras de E-Commerce
*------------------------------------------------------------------------------
PROCEDURE AbrirFormrgr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formrgr")
        loForm = CREATEOBJECT("Formrgr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formrgr" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Regras de E-Commerce:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRPT - Abre formulario de Cadastro Customizado de Relatorios 4Report
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRPT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRPT")
        loForm = CREATEOBJECT("FormRPT")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRPT" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rios 4Report:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRss - Abre formulario de Restricao de Setores (SigCdRss)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRss()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRss")
        loForm = CREATEOBJECT("FormRss")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Restri" + ;
                CHR(231) + CHR(227) + "o de Setores" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Restri" + CHR(231) + CHR(227) + "o de Setores:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormrst - Abre formulario de Exclusividade Por Contas (SigCdRst)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormrst()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formrst")
        loForm = CREATEOBJECT("Formrst")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formrst" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Exclusividade Por Contas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormScl - Abre formulario de cadastro de Situacao de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormScl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormScl")
        loForm = CREATEOBJECT("FormScl")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormScl" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Situa" + CHR(231) + CHR(227) + "o de Contas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSed - Abre formulario de Etiquetas de Sedex
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSed()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSed")
        loForm = CREATEOBJECT("FormSed")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Etiquetas de Sedex" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Etiquetas de Sedex:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTBI - Abre o dialogo de Tabelas de Referencia (impressao da
* tabela de cambio - SIGCDTBI)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTBI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormTBI")
        loForm = CREATEOBJECT("FormTBI")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabelas de Refer" + CHR(234) + "ncia" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Tabelas de Refer" + CHR(234) + "ncia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTPG - Abre formulario de Tipos de Transporte Automatico
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTPG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormTPG")
        loForm = CREATEOBJECT("FormTPG")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Transporte Autom" + CHR(225) + "tico" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Tipos de Transporte Autom" + CHR(225) + "tico:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormVca - Abre formulario de Vinculo Cliente x Vendedor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormVca()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormVca")
        loForm = CREATEOBJECT("FormVca")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de V" + CHR(237) + "nculo Cliente x Vendedor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir V" + CHR(237) + "nculo Cliente x Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVCMV - Abre formulario de Processamento de Lancamentos de
* Centro de Custos nao lancados (SigMvCcr)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVCMV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGMVCMV")
        loForm = CREATEOBJECT("FormSIGMVCMV")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de Lan" + CHR(231) + ;
                       "amentos de Centro de Custos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento de Lan" + CHR(231) + "amentos de Centro de Custos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmvcot - Abre formulario de Cotacao de Compras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvcot()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigmvcot")
        loForm = CREATEOBJECT("Formsigmvcot")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cota" + CHR(231) + CHR(227) + ;
                       "o de Compras" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cota" + CHR(231) + CHR(227) + "o de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSEG - Abre formulario de cadastro de Segmentos de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSEG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSEG")
        loForm = CREATEOBJECT("FormSEG")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Segmentos de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Segmentos de Contas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSET - Abre formulario de Cadastro de Setores
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSET()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSetor")
        loForm = CREATEOBJECT("FormSetor")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Setores" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Setores:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIT - Abre formulario de Cadastro de Situacoes de Telemarketing
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIT")
        loForm = CREATEOBJECT("FormSIT")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Situa" + CHR(231) + CHR(245) + ;
                "es de Telemarketing" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Situa" + CHR(231) + CHR(245) + ;
                     "es de Telemarketing:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSre - Abre formulario de Cadastro de Serie de Nota Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSre()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSre")
        loForm = CREATEOBJECT("FormSre")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de S" + CHR(233) + "rie de Nota Fiscal" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de S" + CHR(233) + "rie de Nota Fiscal:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSrvImpostos - Abre formulario de cadastro de Servicos
* (Impostos/Retencao - SigCdSrv). Nome distinto de AbrirFormSrv (FormSER,
* "Servicos dos Produtos") pois VFP9 trata nomes de procedure sem distincao
* de maiusculas/minusculas.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSrvImpostos()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSRV")
        loForm = CREATEOBJECT("FormSRV")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Servi" + CHR(231) + "os (Impostos)" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Servi" + CHR(231) + "os (Impostos):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSto - Abre formulario de cadastro de Status de Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSto()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSto")
        loForm = CREATEOBJECT("FormSto")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Status de Opera" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Status de Opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTAN - Abre formulario de cadastro de Tipos de Analises
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTAN()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTAN")
        loForm = CREATEOBJECT("FormTAN")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de An" + CHR(225) + "lises" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de An" + CHR(225) + "lises:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTbO - Abre formulario de cadastro de Tabelas de Desconto por Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTbO()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTbO")
        loForm = CREATEOBJECT("FormTbO")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTbv - Abre formulario de cadastro de Tabelas de Descontos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTbv()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTbv")
        loForm = CREATEOBJECT("FormTbv")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabelas de Descontos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tabelas de Descontos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTCL - Abre formulario de cadastro de Classes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTCL()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTCL")
        loForm = CREATEOBJECT("FormTCL")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTfi - Abre formulario de cadastro de Tipos de Fatura
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTfi()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTfi")
        loForm = CREATEOBJECT("FormTfi")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Fatura" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Fatura:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTgp - Abre formulario de cadastro de Tipos de Geracao de O.P.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTgp()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTgp")
        loForm = CREATEOBJECT("FormTgp")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Gera" + CHR(231) + CHR(227) + "o de O.P." + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Gera" + CHR(231) + CHR(227) + "o de O.P.:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTme - Abre formulario de cadastro de Transporte de Movimentacao
*                de Estoque (Configuracao de Transporte/FTP entre empresas)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTme()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTme")
        loForm = CREATEOBJECT("FormTme")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Transporte de Movimenta" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Transporte de Movimenta" + CHR(231) + CHR(227) + "o de Estoque:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTml - Abre formulario de cadastro de Tipos de Material
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTml()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTml")
        loForm = CREATEOBJECT("FormTml")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Material" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Material:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTot - Abre formulario de cadastro de Tipos de Operacoes de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTot()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTot")
        loForm = CREATEOBJECT("FormTot")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Opera" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Opera" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpa - Abre formulario de cadastro de Tipos de Acabamento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpa()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpa")
        loForm = CREATEOBJECT("FormTpa")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Acabamento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Acabamento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpc - Abre formulario de cadastro de Tipos de Composicao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpc()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpc")
        loForm = CREATEOBJECT("FormTpc")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Composi" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Composi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTPD - Abre formulario de cadastro de Tipos de Documentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTPD()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTPD")
        loForm = CREATEOBJECT("FormTPD")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Documentos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Documentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpe - Abre formulario de cadastro de Tipos de Etiquetas de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpe()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpe")
        loForm = CREATEOBJECT("FormTpe")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Etiquetas de Produto" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Etiquetas de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTPR - Abre formulario de cadastro de Subtipos de Transportes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTPR()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTPR")
        loForm = CREATEOBJECT("FormTPR")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Subtipos de Transportes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Subtipos de Transportes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpt - Abre formulario de cadastro de Tipos de Transporte
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpt()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpt")
        loForm = CREATEOBJECT("FormTpt")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Transporte" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Transporte:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormtra - Abre formulario de cadastro de Transportadoras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormtra()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formtra")
        loForm = CREATEOBJECT("Formtra")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Transportadoras" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Transportadoras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTri - Abre formulario de cadastro de Tributacao de Icms
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTri()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTri")
        loForm = CREATEOBJECT("FormTri")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tributa" + CHR(231) + CHR(227) + "o de Icms" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tributa" + CHR(231) + CHR(227) + "o de Icms:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUep - Abre formulario de cadastro de Usuarios Fixos Por Empresa
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUep()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUep")
        loForm = CREATEOBJECT("FormUep")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Fixos Por Empresa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Fixos Por Empresa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUfd - Abre formulario de cadastro de ICMS Interestadual
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUfd()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUfd")
        loForm = CREATEOBJECT("FormUfd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de ICMS Interestadual" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de ICMS Interestadual:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormuni - Abre formulario de cadastro de Unidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormuni()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formuni")
        loForm = CREATEOBJECT("Formuni")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Unidades" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Unidades:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUpd - Abre formulario de cadastro de Unidade Produtiva
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUpd()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUpd")
        loForm = CREATEOBJECT("FormUpd")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Unidade Produtiva" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Unidade Produtiva:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUSA - Abre formulario de cadastro de Usuarios Automaticos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUSA()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUSA")
        loForm = CREATEOBJECT("FormUSA")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormVEN - Abre formulario de cadastro de Presenca de Vendedores
*------------------------------------------------------------------------------
PROCEDURE AbrirFormVEN()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormVEN")
        loForm = CREATEOBJECT("FormVEN")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Presen" + CHR(231) + "a de Vendedores" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Presen" + CHR(231) + "a de Vendedores:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormVis - Abre formulario de cadastro de Visitas de Representantes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormVis()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormVis")
        loForm = CREATEOBJECT("FormVis")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Visitas de Representantes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Visitas de Representantes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmvdis - Abre formulario de Distribuicao por Movimentacao de
* Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvdis()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigmvdis")
        loForm = CREATEOBJECT("Formsigmvdis")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvits()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigmvits")
        loForm = CREATEOBJECT("Formsigmvits")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVMVT - Abre o Acompanhamento Operacional (SigMvMvt) sem
* parametros de drill direto (par_lModal/par_cEmps/par_cDopes/par_nNumes
* ficam com o default .F./""/""/0 do Init - ver FormSIGMVMVT.prg, secao
* CHAMADA): abre nao-modal, com o filtro de Empresa/Operacao/Numero/Periodo
* vazio e editavel, exatamente como "loForm = CREATEOBJECT("FormSIGMVMVT")"
* documentado no cabecalho do form.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVMVT()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGMVMVT")
        loForm = CREATEOBJECT("FormSIGMVMVT")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acompanhamento Operacional" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acompanhamento Operacional:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVTI2 - Abre o visualizador de Titulos Gerados - Processamento
* CMV (SigMvCcr). Dialogo modal (WindowType=1 na propria classe) so' de
* consulta: filtra o periodo do momento da abertura ate o fim do dia (sem
* parametro de entrada, igual ao Init legado - ver FormSIGMVTI2.prg).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVTI2()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGMVTI2")
        loForm = CREATEOBJECT("FormSIGMVTI2")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de T" + CHR(237) + "tulos Gerados" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de T" + CHR(237) + "tulos Gerados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigMvVde - Abre o dialogo de Selecao de Vendedores (SigMvVde).
* Dialogo modal (WindowType=1 na propria classe) sem tabela propria: resolve
* 11 vendedores (contas de SigCdCli) e devolve os codigos escolhidos via
* go_4c_Vendedor (equivalente ao goVendedor global do legado). Sem parametro
* de entrada, igual ao Init legado - ver FormSigMvVde.prg.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigMvVde()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigMvVde")
        loForm = CREATEOBJECT("FormSigMvVde")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Vendedores" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Vendedores:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrChr - Abre a Consulta e Cancelamento de Cheques (SigCqChi).
* Form OPERACIONAL sem parametros de entrada, igual ao Init legado - ver
* FormSigPrChr.prg.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrChr()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigPrChr")
        loForm = CREATEOBJECT("FormSigPrChr")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Consulta e Cancelamento de Cheques" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Consulta e Cancelamento de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGPRIBL - Abre formulario de Impressao de Boleto Bancario
* Via menu: sem chave de movimento e sem controle chamador (par_cChave1="",
* par_oControleChamador=.NULL., defaults do Init) - o usuario escolhe a
* Condicao de Pagamento na propria tela.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRIBL()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGPRIBL")
        loForm = CREATEOBJECT("FormSIGPRIBL")

        IF !INLIST(VARTYPE(loForm), "O", "L")   && .F. = a tela ja avisou e desistiu de abrir
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* NOTA: Este arquivo contem apenas procedimentos
* A chamada de CriarMenuPrincipal() e READ EVENTS deve ser feita
* no programa principal (main.prg)
*------------------------------------------------------------------------------

*==============================================================================
* Abrir* das telas migradas somente no C:\4c (trazidos do menu anterior na
* mescla com o menu do fork, 2026-12-15). Cada um ja chama GarantirClasse e
* mantem o Show() FORA do TRY (CLAUDE.md #29).
*==============================================================================
PROCEDURE AbrirFormSigAtAop()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigAtAop")
        loForm = CREATEOBJECT("FormSigAtAop")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + ;
                       "es do Departamento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + ;
                     "es do Departamento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigAtCla()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigAtCla")
        loForm = CREATEOBJECT("FormSigAtCla")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + ;
                       "o de Atendimento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + ;
                     "o de Atendimento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormsigatsac()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("Formsigatsac")
        loForm = CREATEOBJECT("Formsigatsac")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Atendimento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Atendimento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGCFMQF()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGCFMQF")
        loForm = CREATEOBJECT("FormSIGCFMQF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de M" + CHR(225) + ;
                       "quina de Fundi" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de M" + CHR(225) + ;
                     "quina de Fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigCoPcp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigCoPcp")
        loForm = CREATEOBJECT("FormSigCoPcp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Controle de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Controle de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGFIRLG()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGFIRLG")
        loForm = CREATEOBJECT("FormSIGFIRLG")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Relat" + CHR(243) + ;
                       "rio Gerencial" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Relat" + CHR(243) + ;
                     "rio Gerencial:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGFITBB()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGFITBB")
        loForm = CREATEOBJECT("FormSIGFITBB")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabela de Tributos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tabela de Tributos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigIdIsc()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdIsc")
        loForm = CREATEOBJECT("FormSigIdIsc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigIdIsp()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdIsp")
        loForm = CREATEOBJECT("FormSigIdIsp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o - Servi" + CHR(231) + "os Polidor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o - Servi" + CHR(231) + "os Polidor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigIdIsr()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdIsr")
        loForm = CREATEOBJECT("FormSigIdIsr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de S" + CHR(233) + "ries de RPS" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de S" + CHR(233) + "ries de RPS:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigIdVfn()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdVfn")
        loForm = CREATEOBJECT("FormSigIdVfn")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Confer" + CHR(234) + ;
                       "ncia de Encerramento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Confer" + CHR(234) + ;
                     "ncia de Encerramento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigLcNv2()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcNv2")
        loForm = CREATEOBJECT("FormSigLcNv2")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigLcNv3()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcNv3")
        loForm = CREATEOBJECT("FormSigLcNv3")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigLcNv4()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcNv4")
        loForm = CREATEOBJECT("FormSigLcNv4")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigLcPes()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcPes")
        loForm = CREATEOBJECT("FormSigLcPes")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pesagem" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pesagem:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigmdemp()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigmdemp")
        loForm = CREATEOBJECT("FormSigmdemp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Empresa de Destino" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Empresa de Destino:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGMDVLR()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGMDVLR")
        loForm = CREATEOBJECT("FormSIGMDVLR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Valor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Valor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGMDVND()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGMDVND")
        loForm = CREATEOBJECT("FormSIGMDVND")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Vendedor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormsigmefis()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("Formsigmefis")
        loForm = CREATEOBJECT("Formsigmefis")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Administra" + CHR(231) + CHR(227) + ;
                       "o da Impressora Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Administra" + CHR(231) + CHR(227) + ;
                     "o da Impressora Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigNfcCt()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigNfcCt")
        loForm = CREATEOBJECT("FormSigNfcCt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Executa Processos NFCe" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Executa Processos NFCe:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigOpCgl()
    LOCAL loForm, loException, loc_cInput, loc_nBarras

    loForm = .NULL.

    loc_cInput = INPUTBOX("Informe o c" + CHR(243) + "digo de barras:", ;
        "Hist" + CHR(243) + "rico de Locais", "")
    IF EMPTY(loc_cInput)
        RETURN
    ENDIF
    loc_nBarras = VAL(loc_cInput)
    IF loc_nBarras <= 0
        RETURN
    ENDIF

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigOpCgl")
        loForm = CREATEOBJECT("FormSigOpCgl", loc_nBarras)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Hist" + CHR(243) + "rico de Locais" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Hist" + CHR(243) + "rico de Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGOPCHR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGOPCHR")
        loForm = CREATEOBJECT("FormSIGOPCHR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGOPPEN()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGOPPEN")
        loForm = CREATEOBJECT("FormSIGOPPEN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormSIGOPPEN" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Pend" + CHR(234) + "ncias Em Subn" + CHR(237) + "veis:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormsigopsat()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("Formsigopsat")
        loForm = CREATEOBJECT("Formsigopsat")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formsigopsat" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Integra" + CHR(231) + CHR(227) + "o Aparelho SAT:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY
ENDPROC

PROCEDURE AbrirFormSigOpVda()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigOpVda")
        loForm = CREATEOBJECT("FormSigOpVda")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + ;
                       "o de Arquivos de Vendas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + ;
                     "o de Arquivos de Vendas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigOpVdi()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigOpVdi")
        loForm = CREATEOBJECT("FormSigOpVdi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pesquisa Detalhada" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pesquisa Detalhada:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigReLec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReLec")
        loForm = CREATEOBJECT("FormSigReLec")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Documentos de Encerramento" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Documentos de Encerramento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormsigrelpf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrelpf")
        loForm = CREATEOBJECT("Formsigrelpf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Lucratividade por Fornecedor" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Lucratividade por Fornecedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormsigrem3s()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrem3s")
        loForm = CREATEOBJECT("Formsigrem3s")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o da Ficha Modelo 3" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o da Ficha Modelo 3:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGREMCD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREMCD")
        loForm = CREATEOBJECT("FormSIGREMCD")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                        "o de Conta Di" + CHR(225) + "rio" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                     "o de Conta Di" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSIGREMGR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREMGR")
        loForm = CREATEOBJECT("FormSIGREMGR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                        "o por Grupo" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                     "o por Grupo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

