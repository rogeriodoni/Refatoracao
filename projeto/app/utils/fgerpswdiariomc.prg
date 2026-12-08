*==============================================================================
* fgerpswdiariomc.prg - Funcao global do legado Fortyus: senha do dia do
* modulo MC ("4Control").
*
* TRANSCRICAO LITERAL de SIGFUNCS.PRG (acervo legado em
* C:\4install\FortyusMC\Fortyus\SIGFUNCS.PRG, linhas 5850-5855):
*
*     Function fGerPswDiarioMC(pVal, pDia, pCen) As Character
*     Local lnCnt
*     pCen = Iif(Type([pCen]) = [N], pCen, 0)
*     lnCnt = Val(Substr(Dtoc(pDia), 4, 2) + Left(Dtoc(pDia), 2))+Year(pDia)
*     Return Left(Cdow(Date()),1)+'4C'+ Left(Alltrim(Str(Int(lnCnt * pVal + pCen))),6)
*     Endfunc
*
* Chamada em sigprsenBO.GerarSenha():
*     lcSenha = fGerPswDiarioMC(Val(Sys(1)), Date(), 0)
*
* Esta eh a UNICA tela do acervo que usa a variante "MC" - as demais usam
* fGerPswDiario (ver fgerpswdiario.prg). As duas NAO sao intercambiaveis:
* a MC soma Year(pDia), prefixa a inicial do dia da semana + "4C" e NAO
* completa com zeros a esquerda.
*
* POR QUE TRANSCRITA E NAO IMPLEMENTADA DE NOVO (regra #17): isto eh regra
* de negocio - a senha gerada aqui tem de bater, digito a digito, com a que
* o legado anuncia e envia por e-mail. Tres detalhes que parecem descuido e
* sao do original, portanto PRESERVADOS:
*
*   1. Dtoc(pDia) depende de SET DATE/SET CENTURY. Com DMY/BRITISH (o que
*      config.prg:219 e FormBase.Init estabelecem, como no legado), Left(,2)
*      eh o DIA e Substr(,4,2) o MES, logo lnCnt = Val("MMDD") + ano.
*      Trocar por MONTH()/DAY() daria o mesmo numero AQUI e numero
*      DIFERENTE sob outro SET DATE - por isso fica o Dtoc.
*   2. Cdow(DATE()) usa a data de HOJE, nao pDia. Com pDia = Date() (o unico
*      call site) da no mesmo; com data passada, divergiria. Legado manda.
*   3. Left(...,6) sem padding: resultado mais curto que 6 digitos sai curto
*      mesmo - ao contrario de fGerPswDiario, que usa Right("000000"+...,6).
*
* Regra CLAUDE.md #13/#27 (funcao global do legado chamada pelo codigo
* migrado). Origem: erro406 (2026-12-03) - "File 'fgerpswdiariomc.prg' does
* not exist" ao clicar "Gerar Senha" no FormSigPrSen.
*==============================================================================
LPARAMETERS pVal, pDia, pCen

LOCAL lnCnt, lnCen, ldDia, lnVal

lnVal = IIF(VARTYPE(pVal) = "N", pVal, 0)
ldDia = IIF(VARTYPE(pDia) = "D", pDia, DATE())
lnCen = IIF(VARTYPE(pCen) = "N", pCen, 0)

lnCnt = VAL(SUBSTR(DTOC(ldDia), 4, 2) + LEFT(DTOC(ldDia), 2)) + YEAR(ldDia)

RETURN LEFT(CDOW(DATE()), 1) + "4C" + ;
       LEFT(ALLTRIM(STR(INT(lnCnt * lnVal + lnCen))), 6)
