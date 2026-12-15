* MedirLarguraTextoF5862.prg - mede a largura REAL (pixels) de cada caption
* cujo Say do SCX nao declara Width (classe say = AutoSize). Formula
* documentada no projeto: TXTWIDTH(texto, fonte, tam) * FONTMETRIC(6, ...).
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gcOut
gcOut = "C:\4c\automation\medir_largura_f5862.txt"
STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), gcOut)
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()) + ;
                   CHR(13) + CHR(10), gcOut, 1)

LOCAL ARRAY laCap[12, 3]
laCap[ 1, 1] = "pg1 lbl_4c_Label13"
laCap[ 1, 2] = "Posi" + CHR(231) + CHR(227) + "o Barra Acesso R" + CHR(225) + "pido :"
laCap[ 1, 3] = 445
laCap[ 2, 1] = "pg1 lbl_4c_Lbl_moeda"
laCap[ 2, 2] = "Unidade Padr" + CHR(227) + "o :"
laCap[ 2, 3] = 87
laCap[ 3, 1] = "pg1 lbl_4c_Label1"
laCap[ 3, 2] = "Aceita Pre" + CHR(231) + "o de Venda 0 :"
laCap[ 3, 3] = 46
laCap[ 4, 1] = "pg1 chk_4c_ChkCodigo"
laCap[ 4, 2] = "C" + CHR(243) + "digo"
laCap[ 4, 3] = 188
laCap[ 5, 1] = "pg1 chk_4c_ChkCor"
laCap[ 5, 2] = "Cor"
laCap[ 5, 3] = 188
laCap[ 6, 1] = "pg1 chk_4c_ChkTam"
laCap[ 6, 2] = "Tamanho"
laCap[ 6, 3] = 266
laCap[ 7, 1] = "pg1 chk_4c_ChkEmb"
laCap[ 7, 2] = "Embalagem"
laCap[ 7, 3] = 266
laCap[ 8, 1] = "pg4 lbl_4c_Label1"
laCap[ 8, 2] = "Conserto :"
laCap[ 8, 3] = 146
laCap[ 9, 1] = "pg4 lbl_4c_Label3"
laCap[ 9, 2] = "Retorno do Fornecedor :"
laCap[ 9, 3] = 78
laCap[10, 1] = "pg4 lbl_4c_Label4"
laCap[10, 2] = "Devolu" + CHR(231) + CHR(227) + "o para Cliente :"
laCap[10, 3] = 79
laCap[11, 1] = "pg4 lbl_4c_Label5"
laCap[11, 2] = "Conserto da Loja :"
laCap[11, 3] = 108
laCap[12, 1] = "pg4 lbl_4c_Label2"
laCap[12, 2] = "Conserto p/ Fornecedor :"
laCap[12, 3] = 75

LOCAL lnI, lnPx, lnChar
FOR lnI = 1 TO 12
    lnChar = TXTWIDTH(laCap[lnI, 2], "Tahoma", 8)
    lnPx   = CEILING(lnChar * FONTMETRIC(6, "Tahoma", 8))
    STRTOFILE(PADR(laCap[lnI, 1], 24) + ;
              " len=" + PADL(TRANSFORM(LEN(laCap[lnI, 2])), 2) + ;
              " txtw=" + PADL(TRANSFORM(lnChar), 6) + ;
              " px=" + PADL(TRANSFORM(lnPx), 4) + ;
              " Left=" + PADL(TRANSFORM(laCap[lnI, 3]), 4) + ;
              " fim=" + PADL(TRANSFORM(laCap[lnI, 3] + lnPx), 4) + ;
              " cap=[" + laCap[lnI, 2] + "]" + CHR(13) + CHR(10), gcOut, 1)
ENDFOR

STRTOFILE("AvgCharWidth(Tahoma 8) = " + TRANSFORM(FONTMETRIC(6, "Tahoma", 8)) + ;
          "  Height(1) = " + TRANSFORM(FONTMETRIC(1, "Tahoma", 8)) + ;
          CHR(13) + CHR(10), gcOut, 1)
STRTOFILE("FIM" + CHR(13) + CHR(10), gcOut, 1)
QUIT
