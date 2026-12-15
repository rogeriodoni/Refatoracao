* ProbeF6LookupSigIdVfn849.prg
* Prova que os lookups da Fase 6 do FormSigIdVfn consultam DE VERDADE:
*  (a) o universo das duas tabelas de lookup nao esta vazio;
*  (b) o match EXATO devolve LINHA (RECCOUNT, nao so .T.);
*  (c) a 1a query do AbrirLookupCanonico (LIKE prefixo) devolve LINHA;
*  (d) fAcessoContab/fAcessoContas em modo CHECAGEM (sem os TextBox) devolvem
*      .T./.F. SEM abrir picker - se abrissem, este script ficaria preso no
*      Show() modal e estouraria o timeout (regra #37).
SET SAFETY OFF
SET RESOURCE OFF
SET CONSOLE OFF
SET DEFAULT TO C:\4c\projeto\app\start

PUBLIC gb_4c_ModoTeste
gb_4c_ModoTeste = .T.

LOCAL lcLog, lnCn, lcUsu, lcGrp, lcCta, lcSQL, lnR, llAc
lcLog = "C:\4c\automation\_f6sigidvfn_lookup.log"
STRTOFILE("=== PROBE LOOKUP FASE 6 - FormSigIdVfn ===" + CHR(13) + CHR(10), lcLog)

DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
lnCn = SQLSTRINGCONNECT(ObterStringConexao())
gnConnHandle = lnCn
STRTOFILE("Handle: " + TRANSFORM(lnCn) + CHR(13) + CHR(10), lcLog, 1)

lcUsu = IIF(TYPE("Usuar") = "C", ALLTRIM(Usuar), "<SEM Usuar>")
STRTOFILE("Usuar: [" + lcUsu + "]" + CHR(13) + CHR(10), lcLog, 1)

*-- (a) universo SigCdGcr
lnR = SQLEXEC(gnConnHandle, "SELECT TOP 3 codigos, descrs FROM SigCdGcr ORDER BY codigos", "c1")
STRTOFILE("SigCdGcr  res=" + TRANSFORM(lnR) + " rows=" + ;
    TRANSFORM(IIF(USED("c1"), RECCOUNT("c1"), -1)) + CHR(13) + CHR(10), lcLog, 1)
lcGrp = ""
IF USED("c1") AND RECCOUNT("c1") > 0
    SELECT c1
    GO TOP
    lcGrp = ALLTRIM(c1.codigos)
    SCAN
        STRTOFILE("   GCR [" + ALLTRIM(c1.codigos) + "] " + ALLTRIM(NVL(c1.descrs, "")) + CHR(13) + CHR(10), lcLog, 1)
    ENDSCAN
    USE IN c1
ENDIF

*-- (b) match EXATO do codigo (mesma query de BuscarExato)
IF !EMPTY(lcGrp)
    lcSQL = "SELECT TOP 1 codigos AS Cods, descrs AS Descs FROM SigCdGcr" + ;
            " WHERE codigos = " + EscaparSQL(lcGrp) + " ORDER BY codigos"
    lnR = SQLEXEC(gnConnHandle, lcSQL, "c2")
    STRTOFILE("EXATO GCR [" + lcGrp + "] res=" + TRANSFORM(lnR) + " rows=" + ;
        TRANSFORM(IIF(USED("c2"), RECCOUNT("c2"), -1)) + CHR(13) + CHR(10), lcLog, 1)
    IF USED("c2")
        USE IN c2
    ENDIF

    *-- (c) 1a query do AbrirLookupCanonico (LIKE prefixo em cod OU desc)
    lcSQL = "SELECT codigos AS Cods, descrs AS Descs FROM SigCdGcr" + ;
            " WHERE (codigos LIKE " + EscaparSQL(LEFT(lcGrp, 1) + "%") + ;
            " OR descrs LIKE " + EscaparSQL(LEFT(lcGrp, 1) + "%") + ") ORDER BY codigos"
    lnR = SQLEXEC(gnConnHandle, lcSQL, "c3")
    STRTOFILE("LIKE  GCR [" + LEFT(lcGrp, 1) + "%] res=" + TRANSFORM(lnR) + " rows=" + ;
        TRANSFORM(IIF(USED("c3"), RECCOUNT("c3"), -1)) + CHR(13) + CHR(10), lcLog, 1)
    IF USED("c3")
        USE IN c3
    ENDIF

    *-- (d) fAcessoContab em modo CHECAGEM (3 args, sem TextBox)
    llAc = fAcessoContab(lcUsu, "C", lcGrp)
    STRTOFILE("fAcessoContab(check) [" + lcGrp + "] = " + TRANSFORM(llAc) + CHR(13) + CHR(10), lcLog, 1)
    llAc = fAcessoContab(lcUsu, "C", "ZZZZZZZZZZ")
    STRTOFILE("fAcessoContab(check) [ZZZZZZZZZZ] = " + TRANSFORM(llAc) + CHR(13) + CHR(10), lcLog, 1)
ENDIF

*-- conta de estoque do grupo
lcSQL = "SELECT TOP 3 iclis, rclis FROM SigCdCli" + ;
        IIF(EMPTY(lcGrp), "", " WHERE grupos = " + EscaparSQL(lcGrp)) + " ORDER BY iclis"
lnR = SQLEXEC(gnConnHandle, lcSQL, "c4")
STRTOFILE("SigCdCli grp[" + lcGrp + "] res=" + TRANSFORM(lnR) + " rows=" + ;
    TRANSFORM(IIF(USED("c4"), RECCOUNT("c4"), -1)) + CHR(13) + CHR(10), lcLog, 1)
lcCta = ""
IF USED("c4") AND RECCOUNT("c4") > 0
    SELECT c4
    GO TOP
    lcCta = ALLTRIM(c4.iclis)
    SCAN
        STRTOFILE("   CLI [" + ALLTRIM(c4.iclis) + "] " + ALLTRIM(NVL(c4.rclis, "")) + CHR(13) + CHR(10), lcLog, 1)
    ENDSCAN
    USE IN c4
ENDIF

IF !EMPTY(lcCta)
    lcSQL = "SELECT TOP 1 iclis AS Cods, rclis AS Descs FROM SigCdCli" + ;
            " WHERE iclis = " + EscaparSQL(lcCta) + ;
            " AND (grupos = " + EscaparSQL(lcGrp) + ") ORDER BY iclis"
    lnR = SQLEXEC(gnConnHandle, lcSQL, "c5")
    STRTOFILE("EXATO CLI [" + lcCta + "] res=" + TRANSFORM(lnR) + " rows=" + ;
        TRANSFORM(IIF(USED("c5"), RECCOUNT("c5"), -1)) + CHR(13) + CHR(10), lcLog, 1)
    IF USED("c5")
        USE IN c5
    ENDIF

    llAc = fAcessoContas(lcUsu, lcGrp, "C", lcCta)
    STRTOFILE("fAcessoContas(check) [" + lcGrp + "/" + lcCta + "] = " + TRANSFORM(llAc) + CHR(13) + CHR(10), lcLog, 1)
ENDIF

STRTOFILE("=== FIM (sem travar em picker modal) ===" + CHR(13) + CHR(10), lcLog, 1)
QUIT
