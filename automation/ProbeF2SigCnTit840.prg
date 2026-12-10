* ProbeF2SigCnTit840.prg
* Prova que CarregarDoCursor() mapeia as 39 colunas de cursor_4c_Titulos sem
* estourar "Variable X is not found" e com os TIPOS certos.
*
* NAO abre conexao: cria um cursor LOCAL com a MESMA lista de colunas do SELECT
* de MontarSqlTitulos e usa uma subclasse com Init VAZIO - instanciar o BO de
* verdade sem gnConnHandle abre dialogo e trava o VFP headless (regra #51).
*
* A PROVA eh o arquivo de saida - exit=0 e .fxp nao provam nada.
SET SAFETY OFF
SET RESOURCE OFF
SET EXCLUSIVE OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle, gc_4c_UsuarioLogado
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f2probe840_erro.txt"
gnConnHandle           = -1
gc_4c_UsuarioLogado    = "4CONTROL"

LOCAL loc_cOut, loc_cRel, loc_oBO, loc_nOk

loc_cOut = "C:\4c\automation\_f2probe840.txt"
loc_cRel = ""

IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg"  ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg"   ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SigCnTitBO.prg"   ADDITIVE

*-- Cursor com a MESMA lista/ordem de colunas que o SELECT da UNION produz
SET NULL ON
CREATE CURSOR cursor_4c_Titulos ( ;
    Emps C(3) NULL,       Titulos C(10) NULL,  Vencs T NULL,        Valors N(11,2) NULL, ;
    ValPags N(11,2) NULL, Moedas C(3) NULL,    CidChaves C(20) NULL,EmpDopNcs C(29) NULL, ;
    bGrupos C(10) NULL,   bContas C(10) NULL,  Tipos C(1) NULL,     Pagos C(1) NULL, ;
    Flags N(1) NULL,      Rclis C(50) NULL,    Datas T NULL,        Hist2s C(80) NULL, ;
    TitCancs N(1) NULL,   UsuConfs C(10) NULL, DtConfs T NULL,      Valocurs N(11,2) NULL, ;
    NoperCancs N(7) NULL, UsuAlts C(10) NULL,  TitBans C(12) NULL,  NComps C(30) NULL, ;
    Nopers N(7) NULL,     Dias N(6) NULL,      Rcli2s C(50) NULL,   Jobs C(10) NULL, ;
    Juros N(4,2) NULL,    LancCCEs N(1) NULL,  Dopcs C(20) NULL,    Numcs N(6) NULL, ;
    Emissor C(50) NULL,   VlPagar N(11,2) NULL,rContas C(10) NULL,  Tipo C(1) NULL, ;
    Dopes C(20) NULL,     Numes N(6) NULL,     VOpers C(10) NULL)
SET NULL OFF

loc_cRel = loc_cRel + "COLUNAS NO CURSOR: " + TRANSFORM(FCOUNT("cursor_4c_Titulos")) + CHR(13) + CHR(10)

*-- Linha 1: valores normais
INSERT INTO cursor_4c_Titulos ;
    (Emps, Titulos, Vencs, Valors, ValPags, Moedas, CidChaves, EmpDopNcs, bGrupos, bContas, ;
     Tipos, Pagos, Flags, Rclis, Datas, Hist2s, TitCancs, UsuConfs, DtConfs, Valocurs, ;
     NoperCancs, UsuAlts, TitBans, NComps, Nopers, Dias, Rcli2s, Jobs, Juros, LancCCEs, ;
     Dopcs, Numcs, Emissor, VlPagar, rContas, Tipo, Dopes, Numes, VOpers) ;
    VALUES ;
    ("001", "TIT000123", DATETIME(2026,05,25,0,0,0), 1500.50, 500.25, "BRL", ;
     "CHV0000000000000001", PADR("001", 3) + PADR("DOPC-COBRANCA", 20) + STR(42, 6), ;
     "GRP001", "DEPTO01", " ", "N", 0, "EMITENTE LTDA", DATETIME(2026,05,01,0,0,0), ;
     "HISTORICO COMPLEMENTAR", 0, "CONFER01", DATETIME(2026,05,20,0,0,0), 1500.50, ;
     0, "USUORIG01", "TITBANC0001", "NOME COMPLETO DO USUARIO", 77, -13, ;
     "CONTA RAZAO LTDA", "JOB001", 2.50, 1, "DOPC-COBRANCA", 42, ;
     "EMITENTE LTDA", 1000.25, "RESP01", "P", "DOPE-EMISSAO", 99, "0010000042")

*-- Linha 2: tudo NULL, para provar que TratarNulo/ConverterParaData seguram
INSERT INTO cursor_4c_Titulos (Emps) VALUES (.NULL.)

loc_oBO = CREATEOBJECT("SigCnTitBOProbe")

IF VARTYPE(loc_oBO) != "O"
    loc_cRel = loc_cRel + "FALHA: nao instanciou a subclasse de teste" + CHR(13) + CHR(10)
    STRTOFILE(loc_cRel, loc_cOut)
    QUIT
ENDIF

*-- (A) linha 1
GO TOP IN cursor_4c_Titulos
loc_nOk = loc_oBO.CarregarDoCursor("cursor_4c_Titulos")
loc_cRel = loc_cRel + "--- (A) LINHA COM DADOS: retorno=" + TRANSFORM(loc_nOk) + CHR(13) + CHR(10)
loc_cRel = loc_cRel + loc_oBO.DumpProbe() + CHR(13) + CHR(10)

*-- (B) linha 2 (NULLs)
GO BOTTOM IN cursor_4c_Titulos
loc_nOk = loc_oBO.CarregarDoCursor("cursor_4c_Titulos")
loc_cRel = loc_cRel + "--- (B) LINHA TODA NULL: retorno=" + TRANSFORM(loc_nOk) + CHR(13) + CHR(10)
loc_cRel = loc_cRel + loc_oBO.DumpProbe() + CHR(13) + CHR(10)

*-- (C) EOF: tem de devolver .F. e LIMPAR (nao manter o titulo anterior)
GO TOP IN cursor_4c_Titulos
loc_oBO.CarregarDoCursor("cursor_4c_Titulos")
SELECT cursor_4c_Titulos
GO BOTTOM
SKIP
loc_nOk = loc_oBO.CarregarDoCursor("cursor_4c_Titulos")
loc_cRel = loc_cRel + "--- (C) EOF: retorno=" + TRANSFORM(loc_nOk) + ;
    " (esperado .F.) | Emps apos limpeza=[" + TRANSFORM(loc_oBO.this_cEmps) + "] (esperado vazio)" + CHR(13) + CHR(10)

*-- (D) alias inexistente
loc_nOk = loc_oBO.CarregarDoCursor("cursor_4c_NaoExiste")
loc_cRel = loc_cRel + "--- (D) ALIAS INEXISTENTE: retorno=" + TRANSFORM(loc_nOk) + " (esperado .F.)" + CHR(13) + CHR(10)

*-- (E) default do parametro (omitido) deve cair em cursor_4c_Titulos
GO TOP IN cursor_4c_Titulos
loc_nOk = loc_oBO.CarregarDoCursor()
loc_cRel = loc_cRel + "--- (E) PARAMETRO OMITIDO: retorno=" + TRANSFORM(loc_nOk) + ;
    " | Emps=[" + TRANSFORM(loc_oBO.this_cEmps) + "] (esperado 001)" + CHR(13) + CHR(10)

*-- (F) ObterChavePrimaria (PROTECTED -> exposta pela subclasse de teste)
loc_cRel = loc_cRel + "--- (F) ObterChavePrimaria com CidChaves=[" + ;
    loc_oBO.ChaveProbe() + "]" + CHR(13) + CHR(10)
loc_oBO.this_cCidChaves = ""
loc_cRel = loc_cRel + "    sem CidChaves, cai no EmpDopNcs=[" + loc_oBO.ChaveProbe() + "]" + CHR(13) + CHR(10)
loc_oBO.this_cEmpDopNcs = ""
loc_cRel = loc_cRel + "    sem os dois, monta posicional=[" + loc_oBO.ChaveProbe() + "] len=" + ;
    TRANSFORM(LEN(PADR(loc_oBO.this_cEmps,3) + PADR(loc_oBO.this_cDopcs,20) + STR(loc_oBO.this_nNumcs,6))) + ;
    " (esperado 29)" + CHR(13) + CHR(10)

*-- (G) area de trabalho preservada
SELECT cursor_4c_Titulos
CREATE CURSOR cursor_4c_Outro (x C(1))
loc_cRel = loc_cRel + "--- (G) alias corrente antes=[" + ALIAS() + "]"
GO TOP IN cursor_4c_Titulos
loc_oBO.CarregarDoCursor("cursor_4c_Titulos")
loc_cRel = loc_cRel + " depois=[" + ALIAS() + "] (tem de ser igual)" + CHR(13) + CHR(10)

IF FILE(gc_4c_ArquivoErroTeste)
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + "!!! ERROS CAPTURADOS:" + CHR(13) + CHR(10) + ;
        FILETOSTR(gc_4c_ArquivoErroTeste)
ELSE
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + "NENHUM ERRO CAPTURADO" + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cRel, loc_cOut)
QUIT


*=============================================================================
* Subclasse de teste: Init VAZIO (nao toca em gnConnHandle) e dois metodos que
* expoem o estado - ObterChavePrimaria eh PROTECTED e nao pode ser chamada de
* fora (regra #51), entao o acesso passa por aqui, de DENTRO da hierarquia.
*=============================================================================
DEFINE CLASS SigCnTitBOProbe AS SigCnTitBO

    PROCEDURE Init()
        RETURN .T.
    ENDPROC

    PROCEDURE ChaveProbe()
        RETURN THIS.ObterChavePrimaria()
    ENDPROC

    PROCEDURE DumpProbe()
        LOCAL loc_c
        loc_c = ""
        loc_c = loc_c + "  Emps=[" + TRANSFORM(THIS.this_cEmps) + "] Titulos=[" + TRANSFORM(THIS.this_cTitulos) + "]" + CHR(13) + CHR(10)
        loc_c = loc_c + "  Vencs=" + TRANSFORM(THIS.this_dVencs) + " (VARTYPE=" + VARTYPE(THIS.this_dVencs) + ") " + ;
                        "Datas=" + TRANSFORM(THIS.this_dDatas) + " DtConfs=" + TRANSFORM(THIS.this_dDtConfs) + CHR(13) + CHR(10)
        loc_c = loc_c + "  Valors=" + TRANSFORM(THIS.this_nValors) + " ValPags=" + TRANSFORM(THIS.this_nValPags) + ;
                        " VlPagar=" + TRANSFORM(THIS.this_nVlPagar) + " Valocurs=" + TRANSFORM(THIS.this_nValocurs) + CHR(13) + CHR(10)
        loc_c = loc_c + "  Moedas=[" + TRANSFORM(THIS.this_cMoedas) + "] CidChaves=[" + TRANSFORM(THIS.this_cCidChaves) + "]" + CHR(13) + CHR(10)
        loc_c = loc_c + "  EmpDopNcs=[" + TRANSFORM(THIS.this_cEmpDopNcs) + "] len=" + TRANSFORM(LEN(THIS.this_cEmpDopNcs)) + CHR(13) + CHR(10)
        loc_c = loc_c + "  bGrupos=[" + TRANSFORM(THIS.this_cBGrupos) + "] bContas=[" + TRANSFORM(THIS.this_cBContas) + ;
                        "] Tipos=[" + TRANSFORM(THIS.this_cTipos) + "] Pagos=[" + TRANSFORM(THIS.this_cPagos) + "]" + CHR(13) + CHR(10)
        loc_c = loc_c + "  Flags=" + TRANSFORM(THIS.this_nFlags) + " TitCancs=" + TRANSFORM(THIS.this_nTitCancs) + ;
                        " Nopers=" + TRANSFORM(THIS.this_nNopers) + " NoperCancs=" + TRANSFORM(THIS.this_nNoperCancs) + CHR(13) + CHR(10)
        loc_c = loc_c + "  Dias=" + TRANSFORM(THIS.this_nDias) + " Juros=" + TRANSFORM(THIS.this_nJuros) + ;
                        " LancCCEs=" + TRANSFORM(THIS.this_nLancCCEs) + CHR(13) + CHR(10)
        loc_c = loc_c + "  Rclis=[" + TRANSFORM(THIS.this_cRclis) + "] Rcli2s=[" + TRANSFORM(THIS.this_cRcli2s) + ;
                        "] Emissor=[" + TRANSFORM(THIS.this_cEmissor) + "]" + CHR(13) + CHR(10)
        loc_c = loc_c + "  UsuConfs=[" + TRANSFORM(THIS.this_cUsuConfs) + "] UsuAlts=[" + TRANSFORM(THIS.this_cUsuAlts) + ;
                        "] NComps=[" + TRANSFORM(THIS.this_cNComps) + "] rContas=[" + TRANSFORM(THIS.this_cRContas) + "]" + CHR(13) + CHR(10)
        loc_c = loc_c + "  TitBans=[" + TRANSFORM(THIS.this_cTitBans) + "] Hist2s=[" + TRANSFORM(THIS.this_cHist2s) + ;
                        "] Jobs=[" + TRANSFORM(THIS.this_cJobs) + "]" + CHR(13) + CHR(10)
        loc_c = loc_c + "  Dopcs=[" + TRANSFORM(THIS.this_cDopcs) + "] Numcs=" + TRANSFORM(THIS.this_nNumcs) + ;
                        " Dopes=[" + TRANSFORM(THIS.this_cDopes) + "] Numes=" + TRANSFORM(THIS.this_nNumes) + CHR(13) + CHR(10)
        loc_c = loc_c + "  Tipo=[" + TRANSFORM(THIS.this_cTipo) + "] VOpers=[" + TRANSFORM(THIS.this_cVOpers) + ;
                        "] len=" + TRANSFORM(LEN(THIS.this_cVOpers)) + ;
                        " LEFT3=[" + LEFT(THIS.this_cVOpers, 3) + "]" + CHR(13) + CHR(10)
        RETURN loc_c
    ENDPROC

ENDDEFINE
