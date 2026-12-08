*==============================================================================
* fgerpswdiario.prg - Funcao global do legado Fortyus: senha do dia.
*
* TRANSCRICAO LITERAL de SIGFUNCS.PRG (acervo legado em
* C:\4install\FortyusMC\Fortyus\SIGFUNCS.PRG, linhas 5841-5846):
*
*     Function fGerPswDiario(pVal, pDia, pCen) As Character
*     Local lnCnt
*     pCen = Iif(Type([pCen]) = [N], pCen, 0)
*     lnCnt = Val(Substr(Dtoc(pDia), 4, 2) + Left(Dtoc(pDia), 2))
*     Return Right([000000] + Alltrim(Str(Int(lnCnt * pVal + pCen))), 6)
*     Endfunc
*
* Call sites no projeto migrado (5):
*   sigopsenBO.CalcularSenhaDoDia   - gate de autorizacao por senha do dia
*   sigopcksBO                      - conferencia de cheques
*   SigPrSddBO                      - senha do dia (relatorio/envio)
*   sigtosenBO / Formsigtosen       - senha 4Control do TO
*
* NAO confundir com fGerPswDiarioMC (fgerpswdiariomc.prg), usada so pelo
* SIGPRSEN: a MC soma Year(pDia), prefixa inicial do dia da semana + "4C" e
* nao completa com zeros. Aqui o resultado tem SEMPRE 6 caracteres, pelo
* Right("000000" + ..., 6).
*
* TRANSCRITA, nao reescrita (regra #17): a senha gerada aqui eh COMPARADA
* com a que o usuario digita (sigopsenBO), entao qualquer divergencia de
* formula tranca o usuario fora do sistema - ou, pior, libera com senha
* errada. O Dtoc(pDia) fica como esta: com SET DATE DMY/BRITISH (config.prg
* :219 e FormBase.Init) Left(,2) eh o DIA e Substr(,4,2) o MES, logo
* lnCnt = Val("MMDD"). MONTH()/DAY() daria o mesmo numero aqui e numero
* diferente sob outro SET DATE.
*
* Regra CLAUDE.md #13/#27. Origem: erro406 (2026-12-03) - a variante MC
* apareceu primeiro ("File 'fgerpswdiariomc.prg' does not exist" no botao
* Gerar Senha); esta tem a MESMA origem e os mesmos 5 call sites mortos.
*==============================================================================
LPARAMETERS pVal, pDia, pCen

LOCAL lnCnt, lnCen, ldDia, lnVal

lnVal = IIF(VARTYPE(pVal) = "N", pVal, 0)
ldDia = IIF(VARTYPE(pDia) = "D", pDia, DATE())
lnCen = IIF(VARTYPE(pCen) = "N", pCen, 0)

lnCnt = VAL(SUBSTR(DTOC(ldDia), 4, 2) + LEFT(DTOC(ldDia), 2))

RETURN RIGHT("000000" + ALLTRIM(STR(INT(lnCnt * lnVal + lnCen))), 6)
