*==============================================================================
* ProbeErro410.prg - FormSigLcNv2 (Cadastro de Nivel de Localizacao)
*
* O bug: ao Alterar, as localizacoes marcadas na inclusao nao apareciam
* marcadas na grade, porque o CURSORTOXML do MontarXMLNiveis rodava com
* nFlags = 512 e devolvia string VAZIA - a coluna <nivel> ia em branco para o
* banco. Este probe cobre as duas pontas:
*   1) SERIALIZAR: a chamada corrigida (1, 0, 0, "SchNiveis") produz XML com
*      TODAS as linhas e com as marcas
*   2) RESTAURAR: alimentando o BO com esse XML, CarregarGradeNiveis remarca
*      as linhas certas em cursor_4c_Niveis
* Somente leitura: nada eh gravado em SigLcNv2.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oBO, loc_cXML, loc_nMarcadas, loc_cLista

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("SigLcNv2BO")
loc_oBO = CREATEOBJECT("SigLcNv2BO")

*-- 1) monta a grade como o form faz ao entrar na Page2 (sem marcas gravadas)
loc_oBO.this_cNivel = ""
IF !loc_oBO.CarregarGradeNiveis()
    Reg("CarregarGradeNiveis" + CHR(9) + "DEVOLVEU .F.")
    Reg("FIM")
    QUIT
ENDIF
Reg("GRADE montada de SigLcNv1" + CHR(9) + TRANSFORM(RECCOUNT("cursor_4c_Niveis")) + " linha(s)")
SELECT cursor_4c_Niveis
GO TOP
SCAN
    Reg("   cods=[" + ALLTRIM(cods) + "] descs=[" + ALLTRIM(descs) + "] Marcas=" + TRANSFORM(Marcas))
ENDSCAN

*-- 2) o usuario MARCA a segunda linha (como o clique no checkbox faz)
SELECT cursor_4c_Niveis
GO BOTTOM
REPLACE Marcas WITH 1 IN cursor_4c_Niveis
Reg("")
Reg("MARCADO" + CHR(9) + "cods=[" + ALLTRIM(cursor_4c_Niveis.cods) + "] Marcas=1")

*-- 3) SERIALIZAR exatamente como o MontarXMLNiveis corrigido
SELECT cursor_4c_Niveis
REPLACE ALL pkchaves WITH PADR("CHAVE-TESTE-410", 20)
GO TOP
loc_cXML = ""
CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 0, 0, "SchNiveis")
Reg("CURSORTOXML(1, 0, 0)" + CHR(9) + "len=" + TRANSFORM(LEN(loc_cXML)) + ;
    "  linhas no XML=" + TRANSFORM(OCCURS("<cursor_4c_niveis>", LOWER(loc_cXML))) + ;
    "  " + IIF(LEN(loc_cXML) > 0, "(gravaria conteudo)", "(VAZIO <<<<)"))

*-- comparacao: como estava antes da correcao
LOCAL loc_cXMLAntes
loc_cXMLAntes = ""
SELECT cursor_4c_Niveis
GO TOP
CURSORTOXML("cursor_4c_Niveis", "loc_cXMLAntes", 1, 512, 1, "SchNiveis")
Reg("CURSORTOXML(1, 512, 1) - como estava" + CHR(9) + "len=" + TRANSFORM(LEN(loc_cXMLAntes)) + ;
    "  " + IIF(LEN(loc_cXMLAntes) = 0, "(VAZIO - era este o bug)", "(tinha conteudo?)"))

*-- 4) RESTAURAR: zera a grade e remonta so com o XML, como no Alterar
Reg("")
loc_oBO.this_cNivel = loc_cXML
IF loc_oBO.CarregarGradeNiveis()
    loc_nMarcadas = 0
    loc_cLista    = ""
    SELECT cursor_4c_Niveis
    GO TOP
    SCAN
        IF cursor_4c_Niveis.Marcas <> 0
            loc_nMarcadas = loc_nMarcadas + 1
            loc_cLista = loc_cLista + IIF(EMPTY(loc_cLista), "", ", ") + ALLTRIM(cods)
        ENDIF
    ENDSCAN
    Reg("RESTAURAR a partir do XML" + CHR(9) + TRANSFORM(RECCOUNT("cursor_4c_Niveis")) + ;
        " linha(s), " + TRANSFORM(loc_nMarcadas) + " marcada(s): [" + loc_cLista + "]")
    Reg("VEREDITO" + CHR(9) + IIF(loc_nMarcadas > 0, ;
        "a marcacao VOLTA para a grade no Alterar (ok)", ;
        "NAO voltou <<<<"))
ELSE
    Reg("RESTAURAR" + CHR(9) + "CarregarGradeNiveis devolveu .F.")
ENDIF

*-- 5) o registro que o usuario testou continua com nivel vazio?
IF USED("cursor_4c_Chk")
    USE IN cursor_4c_Chk
ENDIF
IF SQLEXEC(gnConnHandle, "SELECT cods, descs, DATALENGTH(nivel) AS tam FROM SigLcNv2 WITH (NOLOCK) ORDER BY cods", "cursor_4c_Chk") > 0
    Reg("")
    Reg("SigLcNv2 no banco (nao foi tocado por este teste):")
    SELECT cursor_4c_Chk
    SCAN
        Reg("   cods=[" + ALLTRIM(cods) + "] descs=[" + ALLTRIM(descs) + "] nivel=" + ;
            TRANSFORM(NVL(tam, 0)) + " bytes")
    ENDSCAN
    USE IN cursor_4c_Chk
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 900))
ENDIF
Reg("FIM")
QUIT

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
