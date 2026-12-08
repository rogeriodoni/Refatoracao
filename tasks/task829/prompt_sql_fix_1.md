CORRECAO OBRIGATORIA: Colunas SQL invalidas detectadas pelo ValidadorSQLSchema.

PROBLEMAS ENCONTRADOS:
- [SQL-SCHEMA] Linha ~519: Tabela 'TmpTpGop' NAO EXISTE no banco. Verificar nome correto no schema.sql ou codigo original.


SCHEMA DAS TABELAS REFERENCIADAS (colunas validas):


## Trechos relevantes do Form (C:\4c\projeto\app\forms\relatorios\FormSigRePhi.prg):

--- Linhas 500 a 540 ---
500:             .Top           = 31
501:             .Left          = 372
502:             .Width         = 80
503:             .Height        = 23
504:             .Value         = ""
505:             .MaxLength     = 10
506:             .Margin        = 2
507:             .SpecialEffect = 1
508:             .FontName      = "Tahoma"
509:             .FontSize      = 8
510:             .ForeColor     = RGB(0, 0, 0)
511:             .Visible       = .T.
512:         ENDWITH
513:     ENDPROC
514: 
515:     *--------------------------------------------------------------------------
516:     * CarregarTiposGeracaoOP - Transcricao do Init legado (dump linha 270-300)
517:     *   1. TmpTpGop = SELECT 0 AS Acesso, * FROM SigInTgo
518:     *   2. SCAN marcando Acesso=1 onde fChecaAcesso('SIGPRGLOT', Codigos)
519:     *   3. CrTmpTpGop = SELECT * FROM TmpTpGop WHERE Acesso = 1 (READWRITE,
520:     *      indexado em Codigos) - cursor local consumido pelo lookup
521:     *   4. Reccount = 1 -> auto-preenche txt_4c_TpGOp (igual ao legado)
522:     *      Reccount <= 1 -> desabilita o campo (equivalente ao When legado:
523:     *      Return Reccount('CrTmpTpGop') > 1)
524:     *   Pulado em modo de teste/validacao de UI (sem conexao real - regra
525:     *   gnConnHandle/gb_4c_ModoTeste): sem isso SQLEXEC com handle invalido
526:     *   dispara excecao dentro do TRY local, que so' loga e segue (nao quebra
527:     *   o Init), mas evitar a tentativa e' mais limpo e mais rapido no harness.
528:     *--------------------------------------------------------------------------
529:     PROTECTED PROCEDURE CarregarTiposGeracaoOP()
530:         LOCAL loc_lPular, loc_cSQL, loc_nResultado, loc_oErro
531: 
532:         loc_lPular = (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
533:                      (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
534: 
535:         IF !loc_lPular
536:             TRY
537:                 IF USED("TmpTpGop")
538:                     USE IN TmpTpGop
539:                 ENDIF
540: 



## Trechos relevantes do BO (C:\4c\projeto\app\classes\SigRePhiBO.prg):


REGRAS:
1. Use APENAS colunas que existem no schema acima
2. NAO invente nomes - copie EXATAMENTE do schema
3. Se uma coluna nao existe, encontre o nome correto mais proximo no schema
4. Ajuste CREATE CURSOR, SELECT, INSERT, UPDATE e ControlSource
5. NAO altere propriedades visuais (Width, Height, Top, Left, BackColor, etc.)
6. Verifique tipos: SQL BIT = VFP L (Logical), SQL DATETIME = VFP T, SQL CHAR = VFP C

Arquivos para corrigir:
- Form: C:\4c\projeto\app\forms\relatorios\FormSigRePhi.prg
- BO: C:\4c\projeto\app\classes\SigRePhiBO.prg
