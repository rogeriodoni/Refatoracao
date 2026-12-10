#==============================================================================
# CorretorAutomatico.ps1
#
# PROPOSITO: Aplica correÃ§Ãµes automÃ¡ticas para anti-padrÃµes conhecidos em
#            arquivos .prg gerados pela migraÃ§Ã£o
#
# ANTI-PADROES CORRIGIDOS:
#   1. RETURN dentro de TRY/CATCH -> Substituir por atribuiÃ§Ã£o de variÃ¡vel
#   2. THIS.InicializarForm() apÃ³s DODEFAULT -> Remover linha
#   3. loForm.Show(1) -> Substituir por loForm.Show()
#   4. loForm.Release() apÃ³s Show -> Remover linha
#   5. (par_cAlias).campo -> Substituir por SELECT + campo
#   6. Salvar(loc_lNovoRegistro) -> Substituir por Salvar()
#   7. this_cNomeTabela -> this_cTabela
#   8. this_cChavePrimaria -> this_cCampoChave
#   9. VAL(xxx.Value) em campos numericos -> Remover VAL() desnecessario
#  10. Grid.AllowAddNew/.AllowDelete/.AllowEdit -> Remover (nao existem em VFP9)
#  11. BOM UTF-8 no inicio do arquivo -> Remover (VFP9 nao suporta)
#  12. CREATEOBJECT("TamanhoBO") -> CREATEOBJECT("TamBO") (conforme analise.json)
#  13. DEFINE CLASS FormX AS FORM -> DEFINE CLASS FormX AS FormBase
#  14. loc_lResultado vs loc_lSucesso -> Corrigir para nome declarado
#  15. PageFrame.BackColor -> Remover (PageFrame NAO tem BackColor, apenas Pages)
#  16. SetAll("FontName", ..., "Column") -> Grid.FontName (Column NAO tem FontName)
#  17. OptionGroup.Button1 -> OptionGroup.Buttons(1) (via AddObject requer array syntax)
#  18. Caracteres encoding invalido em comentarios -> Substituir por ASCII puro
#  19. PageFrame.ErasePage -> Remover (PageFrame NAO tem ErasePage em VFP9)
#  20. CREATE CURSOR C(N) onde N > 254 -> C(254) (limite VFP9 para campos Character)
#  21. PROTECTED PROCEDURE CarregarLista -> Remover PROTECTED (TesteAutomatico nao consegue chamar)
#  22. .Name em Pages/Columns dentro de WITH -> REMOVER (rename quebra .PageN/.ColumnN referÃªncias posteriores)
#  23. TextBox.ControlSource dentro de Column -> Remover (Column.ControlSource ja faz binding)
#  24. OptionGroup.FontName/.FontSize -> Remover (OptionGroup NAO tem FontName/FontSize, apenas Buttons)
#  26. ELSEIF -> ELSE + IF + ENDIF (VFP9 nao suporta ELSEIF)
#  27. Ternario ? : -> IIF() (VFP9 nao suporta operador ternario)
#  28. LOCATE IN alias FOR -> SELECT alias + LOCATE FOR (VFP9 nao suporta LOCATE IN)
#  29. ShowWindow/WindowType ausentes em Form -> Adicionar ShowWindow=1, WindowType=1 (form fecha imediatamente sem isso)
#  31. Aspas duplicadas com EscaparSQL/FormatarDataSQL -> Remover aspas extras (estas funcoes JA incluem aspas)
#  37. ComboBox.NumberOfElements -> Remover (propriedade NAO existe em VFP9)
#  38. Grid.Panel -> Remover (propriedade NAO existe em VFP9)
#  39. PUBLIC PROCEDURE dentro de DEFINE CLASS -> PROCEDURE (PUBLIC e invalido dentro de classe VFP9)
#  45. IF cond THEN cmd (inline IF com THEN) -> IF cond ENDELSE cmd ENDIF (VFP9 nao suporta THEN)
#  46. COUNT TO var IN alias -> SELECT alias + COUNT TO var (VFP9 COUNT nao tem clausula IN)
#  66. NVL(campo, 0) = 1/0 em campos BIT -> IF/ELSE/ENDIF com VARTYPE (IIF avalia AMBOS ramos, NVL falha com LOGICAL)
#  67. par_nKeyCode = 63 em KeyPress -> 115 (F4=115, NAO 63 que eh '?')
#  70. gb_4c_ValidandoUI sem guard TYPE() em InicializarForm -> Adicionar IF TYPE("gb_4c_ValidandoUI") != "L" guard
#  71. VAL(STR(x.Value)) redundante -> x.Value direto (STR retorna string, VAL reconverte, .Value ja tem tipo correto)
#  72. CREATE CURSOR campo N(1,0) onde schema.sql diz BIT -> L (BIT = LOGICAL no VFP9)
#      Tambem corrige Check1.Value = 0 -> .F. e Check1.Value = 1 -> .T. para campos BIT
#  73. BOParaForm CheckBox.Value = (expr logica) -> IIF(expr, 1, 0) (manter tipo NUMERICO)
#      (Erro501: corrigido $Matches sobrescrito que mutilava a linha - ver #213)
# 213. chk.Value = (bo.this_nX .Value = IIF(bo.this_nX = 1,1,0)) -> chk.Value = IIF(...) (linha mutilada pelo #73 antigo)
#
# PARAMETROS:
#   -ArquivoPrg : Caminho do arquivo .prg a corrigir
#   -TaskDir    : DiretÃ³rio da task (para salvar log de correÃ§Ãµes)
#
# EXEMPLOS:
#   .\CorretorAutomatico.ps1 -ArquivoPrg "<repo>\projeto\app\forms\cadastros\FormCor.prg"
#   .\CorretorAutomatico.ps1 -ArquivoPrg "<repo>\projeto\app\classes\CorBO.prg" -TaskDir "<repo>\tasks\task1"
#
# AUTOR: Sistema de Migracao Automatizada
# DATA: 2026-02-04
#
# POLITICA OBRIGATORIA - SWEEP RETROATIVO:
#   Ao adicionar um novo pattern OU corrigir um pattern existente neste arquivo,
#   eh OBRIGATORIO rodar imediatamente:
#       powershell.exe -ExecutionPolicy Bypass -File <repo>\automation\CorrigirTodosFormularios.ps1
#   Sem isso, forms ja migrados continuam com o anti-pattern ate serem testados manualmente.
#   Historico: task018/UfsBO.prg (PUBLIC FUNCTION) e task001/FormDepartamento.prg (ELSEIF)
#   passaram porque novos patterns/correcoes nao foram aplicados retroativamente.
#==============================================================================

param(
    [Parameter(Mandatory=$false)]
    [string]$ArquivoPrg = "",

    [Parameter(Mandatory=$false)]
    [string]$TaskDir = ""
)

$ErrorActionPreference = "Stop"

#------------------------------------------------------------------------------
# Estrutura para armazenar correÃ§Ãµes aplicadas
#------------------------------------------------------------------------------

# Raiz do repositorio = pasta-pai de automation\. Ate 2026-10-06 os caminhos eram fixos
# em C:\4c\..., que deixou de existir quando o repo passou a viver em C:\4c\refatoracao:
# os patterns que dependem de schema.sql/vbmp/tasks/classes degradavam EM SILENCIO.
# $PSScriptRoot dentro de funcao resolve para a pasta DESTE arquivo, tambem quando o
# script eh dot-sourced (CorrigirTodosFormularios.ps1) - por isso funcao, nao variavel.
function Get-RaizRepo4c { Split-Path -Parent $PSScriptRoot }
$script:Correcoes = @()

function Add-Correcao {
    param(
        [string]$Tipo,
        [int]$Linha,
        [string]$Original,
        [string]$Corrigido,
        [string]$Descricao
    )

    $script:Correcoes += [PSCustomObject]@{
        Tipo = $Tipo
        Linha = $Linha
        Original = $Original
        Corrigido = $Corrigido
        Descricao = $Descricao
    }
}

#------------------------------------------------------------------------------
# FunÃ§Ãµes de correÃ§Ã£o
#------------------------------------------------------------------------------

function Corrigir-ReturnNoTryCatch {
    <#
    .SYNOPSIS
    Pattern #1 - Detecta RETURN dentro de TRY / CATCH / FINALLY (WARNING, nao auto-fix)

    .DESCRIPTION
    MEDIDO NO VFP9 (Erro159, 2026-09-16): qualquer RETURN executado dentro de um bloco
    TRY...ENDTRY dispara "RETURN/RETRY statement not allowed in TRY/CATCH." O teste cobriu
    procedure solta, metodo de classe, RETURN com valor, TRY com FINALLY e TRY aninhado --
    todos estouram. Vale igualmente no bloco TRY, no CATCH e no FINALLY. So e seguro
    DEPOIS do ENDTRY. EXIT / LOOP dentro do TRY sao OK (medidos, nao disparam).

    HISTORICO - dois defeitos desta funcao, corrigidos em 2026-09-16:

      (a) O regex antigo era '^\s*RETURN\s+(.+)$', que EXIGE valor apos o RETURN.
          O `RETURN` BARE -- de longe a forma dominante (761 de 763 sites medidos no
          projeto) -- passava invisivel. Foi assim que o Erro159 chegou ao usuario:
          FormCEP.ValidarEstadosLista tinha dois `RETURN` bare de guarda dentro do TRY
          e o form so quebrava ao filtrar pela UF.

      (b) A "correcao" antiga trocava `RETURN <valor>` por `<var> = <valor>`, o que
          DESCARTA o early-exit: o codigo seguia executando o resto do TRY. Isso troca
          um erro visivel por um comportamento errado silencioso -- pior que o bug.

    Por isso o pattern agora AVISA e nao reescreve. O fix correto e reestruturacao com
    flag, que exige entender o escopo do bloco e nao se faz por regex:

        * ERRADO
        TRY
            IF !THIS.ValidarCampos()
                RETURN
            ENDIF
            THIS.Gravar()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "X")
        ENDTRY

        * CERTO - flag + IF aninhado; RETURN so DEPOIS do ENDTRY
        LOCAL loc_lProsseguir
        loc_lProsseguir = .T.
        TRY
            IF !THIS.ValidarCampos()
                loc_lProsseguir = .F.
            ENDIF
            IF loc_lProsseguir
                THIS.Gravar()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "X")
        ENDTRY

    Origem: Erro159 (2026-09-16, FormCEP.ValidarEstadosLista ao filtrar pela UF).
    #>
    param([string[]]$Linhas)

    $nivelTry = 0
    $blocoAtual = @{}      # nivel -> "TRY" | "CATCH" | "FINALLY"
    $procAtual = "(nivel de arquivo)"
    $sites = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Rastreia o PROCEDURE/FUNCTION corrente so para enriquecer a mensagem
        if ($linha -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+([A-Za-z_][A-Za-z0-9_]*)') {
            $procAtual = $Matches[3]
        }

        if ($linha -match '(?i)^\s*TRY\s*$') {
            $nivelTry++
            $blocoAtual[$nivelTry] = "TRY"
            continue
        }

        if ($linha -match '(?i)^\s*ENDTRY\b') {
            if ($nivelTry -gt 0) {
                $blocoAtual.Remove($nivelTry)
                $nivelTry--
            }
            continue
        }

        if ($nivelTry -gt 0 -and $linha -match '(?i)^\s*CATCH(\s|$)') {
            $blocoAtual[$nivelTry] = "CATCH"
            continue
        }

        if ($nivelTry -gt 0 -and $linha -match '(?i)^\s*FINALLY(\s|$)') {
            $blocoAtual[$nivelTry] = "FINALLY"
            continue
        }

        # RETURN bare OU com valor -- ambos estouram
        if ($nivelTry -gt 0 -and $linha -match '(?i)^\s*RETURN(\s|$)') {
            $sites += [PSCustomObject]@{
                Linha  = $i + 1
                Bloco  = $blocoAtual[$nivelTry]
                Proc   = $procAtual
                Texto  = $linha.Trim()
            }
        }
    }

    if ($sites.Count -gt 0) {
        $lista = ($sites | ForEach-Object { "L$($_.Linha) em $($_.Proc) (bloco $($_.Bloco))" }) -join "; "

        Add-Correcao -Tipo "WARN-001-RETURN-NO-TRY" -Linha $sites[0].Linha `
            -Original $sites[0].Texto -Corrigido "" `
            -Descricao "Pattern #1 WARNING: $($sites.Count) RETURN dentro de TRY/CATCH/FINALLY. Medido no VFP9: TODO RETURN executado dentro de TRY...ENDTRY dispara 'RETURN/RETRY statement not allowed in TRY/CATCH' em RUNTIME (o .prg compila limpo) -- vale para RETURN bare e com valor, no TRY, no CATCH e no FINALLY, com ou sem clausula FINALLY, em procedure solta e em metodo de classe. Guarda de early-exit so quebra quando a condicao e atingida (validacao falha, campo vazio, SQLEXEC falha), por isso o caminho feliz passa nos testes. FIX MANUAL (nao automavel por regex, exige entender o escopo): declarar LOCAL loc_lProsseguir = .T.; trocar cada RETURN por loc_lProsseguir = .F.; envolver o codigo seguinte em IF loc_lProsseguir ... ENDIF; deixar o RETURN unico DEPOIS do ENDTRY. NUNCA trocar 'RETURN <valor>' por '<var> = <valor>' sem envolver o resto do bloco -- isso descarta o early-exit e troca um erro visivel por gravacao errada silenciosa. EXIT e LOOP dentro do TRY sao seguros (medidos). Sites: $lista. Origem: Erro159 (2026-09-16, FormCEP.ValidarEstadosLista ao filtrar pela UF)."

        Write-Host "[Pattern #1] WARNING: $($sites.Count) RETURN dentro de TRY/CATCH/FINALLY - reestruturar com flag (RETURN so apos ENDTRY). $lista" -ForegroundColor Yellow
    }

    # Nao reescreve nada: a correcao correta exige reestruturacao de escopo.
    return $Linhas
}

function Corrigir-InicializarFormDuplicado {
    <#
    .SYNOPSIS
    Remove chamada duplicada de THIS.InicializarForm() apÃ³s DODEFAULT()

    .DESCRIPTION
    FormBase.Init() jÃ¡ chama InicializarForm() internamente.
    Chamar novamente causa erro "A member object with this name already exists"
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $ultimaFoiDodefault = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta DODEFAULT()
        if ($linha -match 'DODEFAULT\s*\(\s*\)') {
            $ultimaFoiDodefault = $true
            $resultado += $linha
            continue
        }

        # Se Ãºltima foi DODEFAULT e esta Ã© InicializarForm, remove
        if ($ultimaFoiDodefault -and $linha -match 'THIS\.InicializarForm\s*\(\s*\)') {
            Add-Correcao -Tipo "INICIALIZAR_DUPLICADO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "Chamada duplicada de InicializarForm removida"
            $ultimaFoiDodefault = $false
            continue  # NÃ£o adiciona a linha
        }

        $ultimaFoiDodefault = $false
        $resultado += $linha
    }

    return $resultado
}

function Corrigir-ShowModal {
    <#
    .SYNOPSIS
    Corrige loForm.Show(1) para loForm.Show()

    .DESCRIPTION
    No novo sistema, forms sÃ£o controlados pelo FormBase.
    Show(1) nÃ£o deve ser usado.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        if ($linha -match '\.Show\s*\(\s*1\s*\)') {
            $novaLinha = $linha -replace '\.Show\s*\(\s*1\s*\)', '.Show()'

            Add-Correcao -Tipo "SHOW_MODAL" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "Show(1) substituido por Show()"

            $resultado += $novaLinha
        }
        else {
            $resultado += $linha
        }
    }

    return $resultado
}

function Corrigir-ReleaseAposShow {
    <#
    .SYNOPSIS
    Remove loForm.Release() apÃ³s Show()

    .DESCRIPTION
    FormBase gerencia o ciclo de vida do form.
    Chamar Release() apÃ³s Show() causa erro.
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $ultimaFoiShow = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta Show()
        if ($linha -match '\.Show\s*\(') {
            $ultimaFoiShow = $true
            $resultado += $linha
            continue
        }

        # Se Ãºltima foi Show e esta Ã© Release, remove
        if ($ultimaFoiShow -and $linha -match '\.Release\s*\(\s*\)') {
            Add-Correcao -Tipo "RELEASE_APOS_SHOW" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "Release() apos Show() removido"
            $ultimaFoiShow = $false
            continue  # NÃ£o adiciona a linha
        }

        # Ignora linhas vazias e comentÃ¡rios para manter contexto
        if ($linha -match '^\s*$' -or $linha -match '^\s*\*') {
            $resultado += $linha
            continue
        }

        $ultimaFoiShow = $false
        $resultado += $linha
    }

    return $resultado
}

function Corrigir-SalvarComParametro {
    <#
    .SYNOPSIS
    Corrige Salvar(loc_lNovoRegistro) para Salvar()

    .DESCRIPTION
    BusinessBase.Salvar() nÃ£o recebe parÃ¢metro.
    Ele usa this_lNovoRegistro internamente.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        if ($linha -match '\.Salvar\s*\(\s*[a-zA-Z_]+\s*\)') {
            $novaLinha = $linha -replace '\.Salvar\s*\([^)]+\)', '.Salvar()'

            Add-Correcao -Tipo "SALVAR_PARAMETRO" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "Salvar() nao recebe parametro"

            $resultado += $novaLinha
        }
        else {
            $resultado += $linha
        }
    }

    return $resultado
}

function Corrigir-NomePropriedadesBO {
    <#
    .SYNOPSIS
    Corrige nomes incorretos de propriedades do BusinessBase

    .DESCRIPTION
    - this_cNomeTabela -> this_cTabela
    - this_cChavePrimaria -> this_cCampoChave
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $modificada = $false

        # this_cNomeTabela -> this_cTabela
        if ($linha -match 'this_cNomeTabela') {
            $linha = $linha -replace 'this_cNomeTabela', 'this_cTabela'
            $modificada = $true
        }

        # this_cChavePrimaria -> this_cCampoChave
        if ($linha -match 'this_cChavePrimaria') {
            $linha = $linha -replace 'this_cChavePrimaria', 'this_cCampoChave'
            $modificada = $true
        }

        if ($modificada) {
            Add-Correcao -Tipo "NOME_PROPRIEDADE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Nome de propriedade corrigido"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-AliasComPonto {
    <#
    .SYNOPSIS
    Corrige (par_cAlias).campo para SELECT + campo

    .DESCRIPTION
    VFP nÃ£o suporta (variavel).campo diretamente.
    Deve usar SELECT (variavel) antes de acessar campos.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Linha de COMENTARIO nao eh codigo: este pattern conserta SINTAXE, e
        # reescrever prosa so destroi documentacao. Medido em 2026-12-10 nos
        # 1383 .prg de projeto\app: das 9 linhas que o pattern mutava, 3 eram
        # comentario - inclusive Formsigopets.prg:1497, onde a licao
        # "NUNCA setar Buttons(N).Value nos radios individuais" virava
        # "NUNCA setar ButtonsValue nos radios individuais". Os 6 sites de
        # CODIGO seguem mutados identicamente.
        if ($linha -match '^\s*\*') {
            $resultado += $linha
            continue
        }

        # Detecta padrÃ£o (par_cAlias).campo ou (loc_cAlias).campo
        # EXCLUI: Columns(n).Prop, Buttons(n).Prop, Pages(n).Prop (acesso por
        # index de colecao VFP). A exigencia do '.' ANTES do nome da colecao
        # deixava passar o acesso que NAO vem precedido de ponto - caso de
        # 'Pages(n).Caption' escrito sem o objeto a esquerda.
        if ($linha -match '\(([a-zA-Z_]+)\)\.([a-zA-Z_]+)' -and $linha -notmatch '\b(Columns|Buttons|Pages|Controls|Objects|Forms|Items)\s*\(') {
            $alias = $Matches[1]
            $campo = $Matches[2]

            # Substitui por apenas o campo (assume que SELECT jÃ¡ foi feito)
            $novaLinha = $linha -replace '\([a-zA-Z_]+\)\.', ''

            Add-Correcao -Tipo "ALIAS_COM_PONTO" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "Sintaxe (alias).campo corrigida"

            $resultado += $novaLinha
        }
        else {
            $resultado += $linha
        }
    }

    return $resultado
}

function Corrigir-TextBoxValueFalse {
    <#
    .SYNOPSIS
    Detecta TextBox sem inicializaÃ§Ã£o de .Value

    .DESCRIPTION
    TextBox.Value default Ã© .F. (false), nÃ£o string vazia.
    Deve inicializar com .Value = ""

    NOTA: Esta correÃ§Ã£o Ã© de detecÃ§Ã£o - nÃ£o corrige automaticamente
    #>
    param([string[]]$Linhas)

    # Esta funÃ§Ã£o apenas detecta, nÃ£o corrige
    # Porque a correÃ§Ã£o depende do contexto (onde estÃ¡ o AddObject)

    return $Linhas
}

function Corrigir-ValDesnecessario {
    <#
    .SYNOPSIS
    Remove VAL() desnecessario e VAL(STR()) redundante em atribuicoes de campos numericos

    .DESCRIPTION
    Padroes detectados e corrigidos:
    - .this_nXXX = VAL(THIS.xxx.Value) -> THIS.xxx.Value (TextBox.Value ja retorna numerico)
    - .this_nXXX = VAL(STR(THIS.xxx.Value)) -> THIS.xxx.Value (STR converte para string, VAL reconverte - redundante)
    - VAL(xxx.txt_4c_XXX.Value) onde XXX indica campo numerico -> xxx.txt_4c_XXX.Value

    NOTA: TextBox.Value ja retorna o tipo correto. VAL() e desnecessario em campos numericos.
    VAL(STR()) e PIOR: STR() converte para string e VAL() reconverte, mas o resultado ja estava correto.
    Pattern #9 (VAL desnecessario) + #71 (VAL(STR()) redundante).
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $modificada = $false

        # Padrao 0 (NOVO #71): VAL(STR(xxx.Value)) -> xxx.Value
        # VAL(STR()) eh redundante - STR converte numerico para string, VAL reconverte para numerico
        # O .Value ja tem o tipo correto, entao ambos wrappers sao desnecessarios
        if ($linha -match 'VAL\s*\(\s*STR\s*\(([^)]+)\.Value\)\s*\)') {
            $novaLinha = $linha -replace 'VAL\s*\(\s*STR\s*\(([^)]+)\.Value\)\s*\)', '$1.Value'
            if ($novaLinha -ne $linha) {
                $linha = $novaLinha
                $modificada = $true
                Add-Correcao -Tipo "VAL_STR_REDUNDANTE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "VAL(STR(x.Value)) redundante -> x.Value direto (Pattern #71)"
            }
        }

        # Padrao 1: .this_nXXX = VAL(THIS.xxx.Value) -> THIS.xxx.Value
        # O campo de destino eh numerico (this_n), TextBox.Value ja retorna numerico
        if ($linha -match '\.this_n\w+\s*=\s*VAL\s*\(([^)]+)\)') {
            $novaLinha = $linha -replace 'VAL\s*\(([^)]+)\.Value\)', '$1.Value'
            if ($novaLinha -ne $linha) {
                $linha = $novaLinha
                $modificada = $true
            }
        }

        # Padrao 2: = VAL(xxx.txt_4c_XXX.Value) onde XXX indica campo numerico
        # Termos que indicam campo numerico: Preco, Valor, Quantidade, Qtd, Numero, Num, Variacao, Percentual
        if ($linha -match '=\s*VAL\s*\([^)]*\.(txt_4c_(?:Preco|Valor|Quantidade|Qtd|Numero|Num|Variacao|Percentual|Total|Saldo|Custo|Comissao|Desconto|Acrescimo|Taxa)\w*)\.Value\)') {
            $novaLinha = $linha -replace 'VAL\s*\(([^)]+)\.Value\)', '$1.Value'
            if ($novaLinha -ne $linha) {
                $linha = $novaLinha
                $modificada = $true
            }
        }

        if ($modificada -and $script:Correcoes[-1].Tipo -ne "VAL_STR_REDUNDANTE") {
            Add-Correcao -Tipo "VAL_DESNECESSARIO" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "VAL() removido de campo numerico"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-GridPropriedadesInvalidas {
    <#
    .SYNOPSIS
    Remove propriedades invÃ¡lidas de Grid que nÃ£o existem em VFP9

    .DESCRIPTION
    As seguintes propriedades NÃƒO EXISTEM no VFP9 Grid:
    - AllowAddNew
    - AllowDelete
    - AllowEdit
    - AllowUpdate

    Claude CLI Ã s vezes gera essas propriedades incorretamente.
    Esta funÃ§Ã£o remove essas linhas para evitar "Property XXX is not found".
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $propriedadesInvalidas = @('AllowAddNew', 'AllowDelete', 'AllowEdit', 'AllowUpdate', 'GridColor')

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $remover = $false

        # Detecta .AllowAddNew = .F. ou .AllowDelete = .T. ou .GridColor = RGB(...) etc.
        foreach ($prop in $propriedadesInvalidas) {
            if ($linha -match "\.$prop\s*=\s*") {
                Add-Correcao -Tipo "GRID_PROPRIEDADE_INVALIDA" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "(removido)" -Descricao "Propriedade $prop nao existe em VFP9 Grid"
                $remover = $true
                break
            }
        }

        if (-not $remover) {
            $resultado += $linha
        }
    }

    return $resultado
}

function Corrigir-NomeClasseBO {
    <#
    .SYNOPSIS
    Corrige nomes de classes BO inconsistentes usando o analise.json

    .DESCRIPTION
    Claude CLI Ã s vezes gera nomes de BO expandidos (ex: TamanhoBO em vez de TamBO).
    Esta funÃ§Ã£o lÃª o analise.json e garante que CREATEOBJECT usa o nome correto.

    Exemplos de correÃ§Ãµes:
    - CREATEOBJECT("TamanhoBO") -> CREATEOBJECT("TamBO")
    - CREATEOBJECT("CorresBO") -> CREATEOBJECT("CorBO")
    #>
    param(
        [string[]]$Linhas,
        [string]$TaskDir
    )

    # Se nÃ£o hÃ¡ TaskDir, retorna sem modificaÃ§Ãµes
    if ([string]::IsNullOrEmpty($TaskDir)) {
        return $Linhas
    }

    # Tenta ler analise.json
    $analiseFile = Join-Path $TaskDir "analise.json"
    if (-not (Test-Path $analiseFile)) {
        return $Linhas
    }

    try {
        $analise = Get-Content $analiseFile -Raw | ConvertFrom-Json
        $boClasseCorreta = $analise.form.boClass

        if ([string]::IsNullOrEmpty($boClasseCorreta)) {
            return $Linhas
        }

        # Extrai o prefixo base (ex: "Tam" de "TamBO", "Cor" de "CorBO")
        $prefixoBase = $boClasseCorreta -replace "BO$", ""

        # GUARD: Verificar se o nome na analise.json conflita com DEFINE CLASS real
        # Se existe um .prg com DEFINE CLASS diferente do analise.json, o DEFINE CLASS vence
        $classesDir = Join-Path (Split-Path $TaskDir -Parent | Split-Path -Parent) "projeto\app\classes"
        if (-not (Test-Path $classesDir)) {
            $classesDir = Join-Path (Get-RaizRepo4c) "projeto\app\classes"
        }
        $boFiles = Get-ChildItem -Path $classesDir -Filter "*BO.prg" -ErrorAction SilentlyContinue
        foreach ($bf in $boFiles) {
            $bfContent = Get-Content $bf.FullName -Raw -ErrorAction SilentlyContinue
            if ($bfContent -match "(?i)DEFINE\s+CLASS\s+(\w+BO)\s+AS") {
                $realDefineClass = $Matches[1]
                $realPrefix = ($realDefineClass -replace '(?i)BO$','').ToLower()
                # Se o prefixo do DEFINE CLASS real contem o prefixo da analise (ou vice-versa)
                # e o DEFINE CLASS real eh diferente do analise.json, nao renomear
                if ($realPrefix.Contains($prefixoBase.ToLower()) -or $prefixoBase.ToLower().Contains($realPrefix)) {
                    if ($realDefineClass -ne $boClasseCorreta) {
                        # DEFINE CLASS real vence sobre analise.json - pular renomeacao
                        return $Linhas
                    }
                }
            }
        }

        # PadrÃµes comuns de expansÃ£o incorreta do Claude
        $expansoes = @{
            "Tam" = @("Tamanho", "Tamanhos", "Size", "Sizes")
            "Cor" = @("Cores", "Color", "Colors", "Colour")
            "Pro" = @("Produto", "Produtos", "Product", "Products")
            "Grp" = @("Grupo", "Grupos", "Group", "Groups")
            "Dep" = @("Departamento", "Departamentos", "Department", "Departments")
            "Car" = @("Cargo", "Cargos", "Position", "Positions")
            "Cli" = @("Cliente", "Clientes", "Client", "Clients", "Customer", "Customers")
            "Ven" = @("Vendedor", "Vendedores", "Salesperson", "Salespersons")
            "For" = @("Fornecedor", "Fornecedores", "Supplier", "Suppliers")
            "Fun" = @("Funcionario", "Funcionarios", "Employee", "Employees")
        }

        $resultado = @()

        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            $linha = $Linhas[$i]
            $linhaOriginal = $linha
            $corrigida = $false

            # Detecta CREATEOBJECT("XXXbo") com nome incorreto
            if ($linha -match 'CREATEOBJECT\s*\(\s*"([^"]+BO)"\s*\)') {
                $boEncontrado = $Matches[1]

                # Se jÃ¡ Ã© o nome correto, pula
                if ($boEncontrado -eq $boClasseCorreta) {
                    $resultado += $linha
                    continue
                }

                # Verifica se Ã© uma variaÃ§Ã£o conhecida
                if ($expansoes.ContainsKey($prefixoBase)) {
                    foreach ($variacao in $expansoes[$prefixoBase]) {
                        $boVariacao = "${variacao}BO"
                        if ($boEncontrado -eq $boVariacao) {
                            $linha = $linha -replace [regex]::Escape("CREATEOBJECT(`"$boVariacao`")"), "CREATEOBJECT(`"$boClasseCorreta`")"
                            Add-Correcao -Tipo "BO_NOME_INCORRETO" -Linha ($i + 1) -Original "CREATEOBJECT(`"$boVariacao`")" -Corrigido "CREATEOBJECT(`"$boClasseCorreta`")" -Descricao "Nome de BO corrigido conforme analise.json"
                            $corrigida = $true
                            break
                        }
                    }
                }

                # Se ainda nÃ£o corrigiu e o nome parece errado (diferente do esperado)
                if (-not $corrigida -and $boEncontrado -ne $boClasseCorreta) {
                    # Verifica se parece ser o mesmo BO (contÃ©m o prefixo ou Ã© variaÃ§Ã£o)
                    $boSemSufixo = $boEncontrado -replace "BO$", ""
                    if ($boSemSufixo.ToLower().Contains($prefixoBase.ToLower()) -or
                        $prefixoBase.ToLower().Contains($boSemSufixo.ToLower().Substring(0, [Math]::Min(3, $boSemSufixo.Length)))) {
                        $linha = $linha -replace [regex]::Escape("CREATEOBJECT(`"$boEncontrado`")"), "CREATEOBJECT(`"$boClasseCorreta`")"
                        Add-Correcao -Tipo "BO_NOME_INCORRETO" -Linha ($i + 1) -Original "CREATEOBJECT(`"$boEncontrado`")" -Corrigido "CREATEOBJECT(`"$boClasseCorreta`")" -Descricao "Nome de BO corrigido conforme analise.json"
                        $corrigida = $true
                    }
                }
            }

            $resultado += $linha
        }

        return $resultado
    }
    catch {
        Write-Host "AVISO: Erro ao processar analise.json: $($_.Exception.Message)" -ForegroundColor Yellow
        return $Linhas
    }
}

function Corrigir-HerancaFormBase {
    <#
    .SYNOPSIS
    Corrige DEFINE CLASS X AS FORM -> DEFINE CLASS X AS FormBase

    .DESCRIPTION
    Forms devem herdar de FormBase, nÃ£o de FORM nativo do VFP.
    Isso garante que mÃ©todos e propriedades do framework estejam disponÃ­veis.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Detecta DEFINE CLASS XxxForm AS FORM (mas nÃ£o FormBase)
        if ($linha -match '^\s*DEFINE\s+CLASS\s+Form\w+\s+AS\s+FORM\s*$' -and $linha -notmatch 'FormBase') {
            $linha = $linha -replace '\bAS\s+FORM\s*$', 'AS FormBase'
            Add-Correcao -Tipo "HERANCA_FORMBASE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Form deve herdar de FormBase, nao FORM"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-VariavelResultadoSucesso {
    <#
    .SYNOPSIS
    Corrige uso de loc_lResultado quando loc_lSucesso foi declarado (e vice-versa)

    .DESCRIPTION
    Erro comum onde se declara LOCAL loc_lSucesso mas depois usa loc_lResultado.
    Esta funÃ§Ã£o detecta a inconsistÃªncia e corrige para usar o nome declarado.
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $variavelDeclarada = $null
    $escopo = 0  # Rastreia PROCEDURE/ENDPROC para escopo local

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $linhaUpper = $linha.ToUpper().Trim()

        # Detecta inÃ­cio de procedimento
        if ($linhaUpper -match '^(PROCEDURE|FUNCTION)\s+') {
            $escopo++
            $variavelDeclarada = $null
        }

        # Detecta fim de procedimento
        if ($linhaUpper -match '^(ENDPROC|ENDFUNC)') {
            $escopo--
            $variavelDeclarada = $null
        }

        # Detecta declaraÃ§Ã£o LOCAL loc_lSucesso ou loc_lResultado
        if ($linha -match '\bLOCAL\b.*\b(loc_lSucesso|loc_lResultado)\b') {
            if ($linha -match '\bloc_lSucesso\b') {
                $variavelDeclarada = "loc_lSucesso"
            } elseif ($linha -match '\bloc_lResultado\b') {
                $variavelDeclarada = "loc_lResultado"
            }
        }

        # Se temos uma variÃ¡vel declarada, corrige usos inconsistentes
        if ($variavelDeclarada -eq "loc_lSucesso" -and $linha -match '\bloc_lResultado\b') {
            $linha = $linha -replace '\bloc_lResultado\b', 'loc_lSucesso'
            Add-Correcao -Tipo "VARIAVEL_INCONSISTENTE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Corrigido loc_lResultado -> loc_lSucesso (conforme declaracao)"
        }
        elseif ($variavelDeclarada -eq "loc_lResultado" -and $linha -match '\bloc_lSucesso\b' -and $linha -notmatch '\bLOCAL\b') {
            $linha = $linha -replace '\bloc_lSucesso\b', 'loc_lResultado'
            Add-Correcao -Tipo "VARIAVEL_INCONSISTENTE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Corrigido loc_lSucesso -> loc_lResultado (conforme declaracao)"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PageFrameBackColor {
    <#
    .SYNOPSIS
    Remove .BackColor de PageFrame (PageFrame NAO tem essa propriedade)

    .DESCRIPTION
    PageFrame NAO tem propriedade BackColor - apenas as Pages internas tem.
    Esta correcao remove linhas como ".BackColor = RGB(...)" quando estao
    diretamente no PageFrame (nao em .Page1.BackColor, .Page2.BackColor, etc).
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $dentroWithPageFrame = $false
    $nomePageFrame = ""

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Detecta AddObject PageFrame e captura o nome
        if ($linha -match 'AddObject\s*\(\s*["\x27](\w+)["\x27]\s*,\s*["\x27]PageFrame["\x27]\s*\)') {
            $nomePageFrame = $Matches[1]
        }

        # Detecta inicio de WITH para o PageFrame
        if ($linha -match "^\s*WITH\s+(THIS\.)?$nomePageFrame\s*$" -and $nomePageFrame -ne "") {
            $dentroWithPageFrame = $true
        }

        # Detecta fim do WITH
        if ($linha -match '^\s*ENDWITH\s*$' -and $dentroWithPageFrame) {
            $dentroWithPageFrame = $false
        }

        # Remove .BackColor direto no PageFrame (NAO em .Page1.BackColor, etc)
        if ($dentroWithPageFrame -and $linha -match '^\s*\.BackColor\s*=' -and $linha -notmatch '\.Page\d+\.BackColor') {
            Add-Correcao -Tipo "PAGEFRAME_BACKCOLOR" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(linha removida)" -Descricao "Removido .BackColor de PageFrame (PageFrame nao tem essa propriedade)"
            continue  # Pula esta linha (nao adiciona ao resultado)
        }

        # Remove pgf_xxx.BackColor fora de WITH (acesso direto)
        if ($linha -match '^\s*(THIS\.)?[\w]+\.BackColor\s*=' -and $linha -notmatch '\.Page\d+\.BackColor') {
            # Verifica se eh um PageFrame conhecido
            if ($linha -match "(THIS\.)?($nomePageFrame)\.BackColor" -and $nomePageFrame -ne "") {
                Add-Correcao -Tipo "PAGEFRAME_BACKCOLOR" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(linha removida)" -Descricao "Removido .BackColor de PageFrame (PageFrame nao tem essa propriedade)"
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-SetAllFontNameColumn {
    <#
    .SYNOPSIS
    Corrige SetAll("FontName", ..., "Column") -> Grid.FontName

    .DESCRIPTION
    Column NAO tem propriedade FontName - apenas Grid tem.
    SetAll com "Column" para FontName causa "Property FONTNAME is not found".
    Solucao: Definir FontName diretamente no Grid.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Detecta .SetAll("FontName", "xxx", "Column")
        if ($linha -match '\.SetAll\s*\(\s*"FontName"\s*,\s*"([^"]+)"\s*,\s*"Column"\s*\)') {
            $fonte = $Matches[1]
            $novaLinha = $linha -replace '\.SetAll\s*\(\s*"FontName"\s*,\s*"[^"]+"\s*,\s*"Column"\s*\)', ".FontName = `"$fonte`""
            Add-Correcao -Tipo "SETALL_FONTNAME_COLUMN" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "Column NAO tem FontName - definir no Grid"
            $resultado += $novaLinha
        }
        # Detecta .SetAll("FontSize", n, "Column") - tambem corrigir
        elseif ($linha -match '\.SetAll\s*\(\s*"FontSize"\s*,\s*(\d+)\s*,\s*"Column"\s*\)') {
            $tamanho = $Matches[1]
            $novaLinha = $linha -replace '\.SetAll\s*\(\s*"FontSize"\s*,\s*\d+\s*,\s*"Column"\s*\)', ".FontSize = $tamanho"
            Add-Correcao -Tipo "SETALL_FONTSIZE_COLUMN" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "Column NAO tem FontSize - definir no Grid"
            $resultado += $novaLinha
        }
        else {
            $resultado += $linha
        }
    }

    return $resultado
}

function Corrigir-OptionGroupButton {
    <#
    .SYNOPSIS
    Corrige .Button1/.Button2 -> .Buttons(1)/.Buttons(2)

    .DESCRIPTION
    OptionGroup criado via AddObject requer sintaxe de array para acessar botoes.
    .Button1 causa "Unknown member BUTTON1".
    Solucao: Usar .Buttons(1), .Buttons(2), etc.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $modificada = $false

        # Detecta .Button1, .Button2, .Button3, etc.
        if ($linha -match '\.Button(\d+)\.') {
            $numero = $Matches[1]
            $linha = $linha -replace "\.Button$numero\.", ".Buttons($numero)."
            $modificada = $true
        }

        if ($modificada) {
            Add-Correcao -Tipo "OPTIONGROUP_BUTTON" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "OptionGroup via AddObject requer .Buttons(n)"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-EncodingInvalido {
    <#
    .SYNOPSIS
    Substitui APENAS o REPLACEMENT CHAR U+FFFD (chr 65533 / "ï¿½") por '?' em comentarios.

    .DESCRIPTION
    Quando um arquivo com encoding invalido eh decodificado como UTF-8, bytes
    invalidos viram o REPLACEMENT CHAR U+FFFD (ï¿½ / chr 65533). Esse char eh
    o unico sinal REAL de "encoding invalido" — outros chars > 127 (a=225,
    ao=227, c=231, e=233, i=237, o=243, u=250, e Unicode ampliado como —, →,
    «, », etc) sao LEGITIMOS em comentarios e NAO devem ser substituidos.

    BUG PRE-FIX (2026-08-04): esta funcao substituia QUALQUER char > 127 por
    '?', destruindo acentos legitimos em comentarios (ex: "Codigo do Relatorio"
    perdia todas as acentuacoes) e chars Unicode uteis. Observado apos sweep
    global em ~5 arquivos (SIGPRCCRBO, SIGPRIBLBO, SigReFtpBO, FormDepartamento).

    FIX: filtrar SOMENTE U+FFFD (o sinal real de dano).
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $replacementChar = [char]0xFFFD  # U+FFFD REPLACEMENT CHARACTER (ï¿½)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $modificada = $false

        # Detecta linhas de comentario (* no inicio)
        if ($linha -match '^\s*\*') {
            if ($linha.IndexOf($replacementChar) -ge 0) {
                # Substitui APENAS U+FFFD por '?' — preserva acentos e Unicode legitimos
                $linha = $linha.Replace($replacementChar, '?')
                $modificada = $true
            }
        }

        if ($modificada) {
            Add-Correcao -Tipo "ENCODING_INVALIDO" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "REPLACEMENT CHAR U+FFFD (sinal de dano de encoding) substituido por '?' em comentario. Chars Unicode legitimos preservados."
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PageFrameErasePage {
    <#
    .SYNOPSIS
    Remove propriedade ErasePage de PageFrame (nao existe em VFP9)

    .DESCRIPTION
    PageFrame NAO tem propriedade ErasePage em VFP9.
    Gera erro "Property ERASEPAGE is not found" em runtime.
    Esta funcao remove a linha para evitar o erro.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Detecta .ErasePage = .T. ou .ErasePage = .F.
        if ($linha -match '^\s*\.ErasePage\s*=\s*\.(?:T|F)\.') {
            Add-Correcao -Tipo "PAGEFRAME_ERASEPAGE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "(removido)" -Descricao "Propriedade ErasePage nao existe em VFP9 PageFrame"
            # Nao adiciona a linha (remove)
        }
        else {
            $resultado += $linha
        }
    }

    return $resultado
}

function Corrigir-CreateCursorFieldWidth {
    <#
    .SYNOPSIS
    Corrige C(N) > 254 em CREATE CURSOR para C(254)

    .DESCRIPTION
    VFP9 limita campos Character em CREATE CURSOR a 254 caracteres.
    C(290), C(300) etc. causam "Field width or number of decimal places is invalid".
    Esta funcao substitui C(N) onde N > 254 por C(254).
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Processa apenas linhas com CREATE CURSOR
        if ($linha -match 'CREATE\s+CURSOR') {
            $linhaCorrigida = [regex]::Replace($linha, 'C\((\d+)\)', {
                param($m)
                $n = [int]$m.Groups[1].Value
                if ($n -gt 254) { "C(254)" } else { $m.Value }
            })
            if ($linhaCorrigida -ne $linhaOriginal) {
                Add-Correcao -Tipo "CREATE_CURSOR_FIELD_WIDTH" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linhaCorrigida.Trim() -Descricao "VFP9: Campo C() em CREATE CURSOR limitado a 254 chars - substituido por C(254)"
                $linha = $linhaCorrigida
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-CarregarListaProtected {
    <#
    .SYNOPSIS
    Pattern #196: Remove PROTECTED de metodos que TesteAutomatico.prg chama
    direto no oForm (nao so BINDEVENT).

    .DESCRIPTION
    TesteAutomatico.prg chama alguns metodos como `THIS.oForm.Metodo()` de
    FORA da classe do form (CarregarLista, AlternarPagina,
    AjustarBotoesPorModo, BtnIncluirClick, BtnCancelarClick - lista fechada,
    ver grep por 'THIS.oForm.' no proprio TesteAutomatico.prg).
    PEMSTATUS(oForm, "Metodo", 5) retorna .T. mesmo se o metodo for
    PROTECTED (so verifica existencia, nao escopo de acesso) - o teste entra
    no branch, mas a chamada real de fora da classe esbarra na protecao e
    falha com "Property METODO is not found." em runtime.
    Origem: Erro157 (2026-09-09, FormTCL.AjustarBotoesPorModo - task533).
    Complementa CLAUDE.md #3 (BINDEVENT exige PUBLIC).
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $metodosHarness = 'CarregarLista|AlternarPagina|AjustarBotoesPorModo|BtnIncluirClick|BtnCancelarClick'
    $rxProtected = "^(\s*)PROTECTED\s+(PROCEDURE|FUNCTION)\s+($metodosHarness)\b"

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        if ($linha -match "(?i)$rxProtected") {
            $linha = $linha -replace '(?i)PROTECTED\s+', ''
            Add-Correcao -Tipo "PATTERN196_METODO_HARNESS_PROTECTED" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Pattern #196: metodo chamado direto por TesteAutomatico.prg (THIS.oForm.Metodo()) deve ser PUBLIC - PEMSTATUS retorna .T. mesmo PROTECTED, mas a chamada externa real falha com 'Property is not found'"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PublicProcedureEmDefineClass {
    <#
    .SYNOPSIS
    Remove PUBLIC de declaracoes PROCEDURE/FUNCTION dentro de DEFINE CLASS

    .DESCRIPTION
    VFP9 nao aceita 'PUBLIC PROCEDURE' nem 'PUBLIC FUNCTION' dentro de DEFINE CLASS.
    Todos os metodos dentro de uma classe sao PUBLIC por default.
    Apenas PROTECTED e HIDDEN sao modifiers validos.
    'PUBLIC PROCEDURE'/'PUBLIC FUNCTION' causa "Syntax error" na compilacao,
    seguido de cascade de "Statement is not valid in a class definition"
    e em runtime o CREATEOBJECT do BO retorna .F. -> "VARTYPE retornou: L"
    ao tentar abrir o form. Bug observado na task018 (UfsBO.prg).
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $dentroDeClasse = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $linhaTrimmed = $linha.TrimStart()

        # Detectar inicio de DEFINE CLASS
        if ($linhaTrimmed -match '^DEFINE\s+CLASS\b' -and $linhaTrimmed -notmatch '^\s*\*') {
            $dentroDeClasse = $true
        }

        # Detectar fim de DEFINE CLASS
        if ($linhaTrimmed -match '^ENDDEFINE\b' -and $dentroDeClasse) {
            $dentroDeClasse = $false
        }

        # Dentro de classe: PUBLIC PROCEDURE/FUNCTION -> PROCEDURE/FUNCTION
        if ($dentroDeClasse -and $linhaTrimmed -match '^PUBLIC\s+(PROCEDURE|FUNCTION)\s+' -and $linhaTrimmed -notmatch '^\s*\*') {
            $tipoMetodo = $matches[1]
            $linha = $linha -replace "PUBLIC\s+$tipoMetodo", $tipoMetodo
            Add-Correcao -Tipo "PUBLIC_PROCEDURE_EM_DEFINE_CLASS" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "PUBLIC $tipoMetodo invalido dentro de DEFINE CLASS - removido PUBLIC"
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PageNameOrdering {
    <#
    .SYNOPSIS
    REMOVE .Name de Pages e Columns (dentro e fora de WITH blocks)

    .DESCRIPTION
    Em VFP9, .Name RENOMEIA o objeto. Qualquer acesso posterior via .Page1/.Column1
    falha com "Unknown member PAGE1/COLUMN1". Reordenar NAO resolve porque o resto
    do cÃ³digo continua usando .Page1/.Page2/.Column1 etc.

    Detecta 3 padroes:
      1. Dentro de WITH: .Name = "xxx"           (quando WITH Ã© de Page/Column)
      2. Fora de WITH:   varName.PageN.Name = ... (formato direto)
      3. Fora de WITH:   varName.ColumnN.Name = ... (formato direto)

    EXEMPLO (problema - dentro de WITH):
        WITH THIS.pgf_4c_1.Page1
            .Caption = "Saldo"
            .Name    = "SALDO"   <- renomeia! .Page1 deixa de existir
        ENDWITH
        loc_o = THIS.pgf_4c_1.Page1  <- FALHA!

    EXEMPLO (corrigido):
        WITH THIS.pgf_4c_1.Page1
            .Caption = "Saldo"
            && .Name removido - renomear Pages/Columns quebra referÃªncias
        ENDWITH
    #>
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]@()
    $dentroWithPageCol = $false
    $withTarget = ""

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaTrimmed = $linha.Trim()

        # Detecta inicio de WITH para Page ou Column
        if ($linhaTrimmed -match '(?i)^WITH\s+.*\.(Page\d+|Column\d+)\s*$') {
            $dentroWithPageCol = $true
            $withTarget = $Matches[1]
        }
        # Detecta fim de WITH
        if ($linhaTrimmed -match '(?i)^ENDWITH\s*$') {
            $dentroWithPageCol = $false
            $withTarget = ""
        }

        # Padrao 1: .Name = "xxx" dentro de WITH de Page/Column
        if ($dentroWithPageCol -and $linhaTrimmed -match '(?i)^\.Name\s*=\s*"') {
            $originalText = $linhaTrimmed
            Add-Correcao -Tipo "REMOVE_PAGE_COL_NAME" -Linha ($i + 1) -Original $originalText -Corrigido "(removido)" -Descricao ".Name em $withTarget dentro de WITH REMOVIDO - rename quebra referÃªncias .${withTarget}"
            continue  # Pula a linha (remove)
        }

        # Padrao 2: varName.PageN.Name = ... (fora de WITH)
        if ($linhaTrimmed -match '(?i)^\w+\.Page\d+\.Name\s*=') {
            $originalText = $linhaTrimmed
            Add-Correcao -Tipo "REMOVE_PAGE_COL_NAME" -Linha ($i + 1) -Original $originalText -Corrigido "(removido)" -Descricao ".PageN.Name REMOVIDO - rename quebra referÃªncias posteriores via .PageN"
            continue
        }

        # Padrao 3: varName.ColumnN.Name = ... (fora de WITH)
        if ($linhaTrimmed -match '(?i)^\w+\.Column\d+\.Name\s*=') {
            $originalText = $linhaTrimmed
            Add-Correcao -Tipo "REMOVE_PAGE_COL_NAME" -Linha ($i + 1) -Original $originalText -Corrigido "(removido)" -Descricao ".ColumnN.Name REMOVIDO - rename quebra referÃªncias posteriores via .ColumnN"
            continue
        }

        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

function Corrigir-TextBoxControlSourceEmColumn {
    <#
    .SYNOPSIS
    Remove .ControlSource de TextBox/CheckBox adicionados via AddObject em Grid Columns

    .DESCRIPTION
    Quando um TextBox e adicionado via loc_oCol.AddObject("txt", "TextBox"), o VFP9
    usa o Column.ControlSource para o binding de dados. Se o TextBox tambem tiver
    seu proprio .ControlSource, ocorre "Parent object will not allow this property setting"
    porque TextBox.Value = .F. (logico) nao corresponde ao tipo do campo do cursor.

    Esta funcao detecta o padrao:
        loc_oCol.AddObject("txt_xxx", "TextBox")
        WITH loc_oCol.txt_xxx
            .ControlSource = "Cursor.Campo"  <- REMOVER (redundante e causa erro)
            .FontName = ...
        ENDWITH
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $dentroDeColumnControl = $false
    $profundidadeWith = 0
    $nomesControlesEmColuna = [System.Collections.Generic.HashSet[string]]@()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha     = $Linhas[$i]
        $linhaOriginal = $linha

        # Detecta AddObject de TextBox ou CheckBox em loc_oCol
        if ($linha -match 'loc_oCol\.AddObject\("([^"]+)",\s*"(?:TextBox|CheckBox)"\)') {
            [void]$nomesControlesEmColuna.Add($Matches[1])
        }

        # Detecta inicio de WITH block para controle em coluna
        if ($linha -match '^\s*WITH\s+loc_oCol\.(\w+)\s*$') {
            $nomeCtrl = $Matches[1]
            if ($nomesControlesEmColuna.Contains($nomeCtrl)) {
                $dentroDeColumnControl = $true
                $profundidadeWith = 1
            }
        }
        elseif ($dentroDeColumnControl) {
            if ($linha -match '^\s*WITH\b') {
                $profundidadeWith++
            }
            elseif ($linha -match '^\s*ENDWITH\b') {
                $profundidadeWith--
                if ($profundidadeWith -le 0) {
                    $dentroDeColumnControl = $false
                    $profundidadeWith = 0
                }
            }
            elseif ($profundidadeWith -eq 1 -and $linha -match '^\s*\.ControlSource\s*=') {
                # Remove ControlSource redundante dentro de controle em Column
                Add-Correcao -Tipo "TEXTBOX_CONTROLSOURCE_COLUMN" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "(removido)" -Descricao "TextBox/CheckBox em Grid Column nao deve ter .ControlSource proprio - Column.ControlSource ja faz o binding"
                # Substitui a linha por comentario explicativo
                $linha = ($linha -replace '\.ControlSource\s*=.*$', '&& ControlSource omitido: Column.ControlSource ja faz o binding')
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-OptionGroupFontName {
    <#
    .SYNOPSIS
    Remove .FontName/.FontSize de OptionGroup e CommandGroup (nao existem, usar nas Buttons)

    .DESCRIPTION
    OptionGroup e CommandGroup criados via AddObject NAO possuem propriedades FontName/FontSize.
    Essas propriedades devem ser definidas nas Buttons individuais (.Buttons(1), .Buttons(2), etc.).
    Tentar definir .FontName no grupo causa "Property FONTNAME is not found".
    Esta funcao detecta o padrao:
        AddObject("xxx", "OptionGroup") ou AddObject("xxx", "CommandGroup")
        WITH ... .xxx
            .FontName = "Tahoma"   <- REMOVER
            .FontSize = 8          <- REMOVER
        ENDWITH
    #>
    param([string[]]$Linhas)

    # NOTA (Erro177_Corretor, 2026-09-25): a versao anterior usava um unico
    # bool $insideGroupWith que virava .F. no PRIMEIRO ENDWITH encontrado -
    # inclusive o ENDWITH de um WITH .Buttons(N) ANINHADO dentro do WITH do
    # grupo. Resultado: FontName/FontSize eram removidos so do Buttons(1)
    # (falso positivo - CommandButton/OptionButton individual TEM FontName/
    # FontSize; quem nao tem eh o GRUPO) e os demais botoes ficavam intactos
    # so por acidente de ordem. Corrigido para pilha: cada WITH aninhado tem
    # o proprio estado "remover ou nao", suspenso ao entrar num WITH que nao
    # seja o do grupo (ex.: .Buttons(N)) e restaurado ao fechar esse ENDWITH.
    $resultado = @()
    $groupNames = [System.Collections.Generic.HashSet[string]]@()
    $withStack = [System.Collections.Generic.Stack[bool]]::new()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha
        $remover = $false

        # Detecta AddObject de OptionGroup ou CommandGroup
        if ($linha -match 'AddObject\s*\(\s*"([^"]+)"\s*,\s*"(OptionGroup|CommandGroup)"\s*\)') {
            [void]$groupNames.Add($Matches[1])
        }

        $insideGroupWith = ($withStack.Count -gt 0) -and $withStack.Peek()

        if ($linha -match '^\s*WITH\s+') {
            $ehGroupWith = $false
            foreach ($name in $groupNames) {
                if ($linha -match "\.$([regex]::Escape($name))\s*$") {
                    $ehGroupWith = $true
                    break
                }
            }

            if ($ehGroupWith) {
                $withStack.Push($true)
            }
            elseif ($insideGroupWith) {
                # WITH aninhado dentro do grupo (tipicamente .Buttons(N)) -
                # suspende a remocao: o membro individual TEM FontName/FontSize.
                $withStack.Push($false)
            }
            else {
                $withStack.Push($false)
            }

            $insideGroupWith = ($withStack.Count -gt 0) -and $withStack.Peek()
        }

        # Dentro do WITH direto do grupo (nao de um Buttons(N) aninhado),
        # remover FontName/FontSize.
        if ($insideGroupWith) {
            if ($linha -match '^\s*\.FontName\s*=') {
                $remover = $true
                Add-Correcao -Tipo "GROUP_FONTNAME" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "(removido)" -Descricao "OptionGroup/CommandGroup NAO tem FontName - definir nas Buttons individuais"
            }
            elseif ($linha -match '^\s*\.FontSize\s*=') {
                $remover = $true
                Add-Correcao -Tipo "GROUP_FONTSIZE" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "(removido)" -Descricao "OptionGroup/CommandGroup NAO tem FontSize - definir nas Buttons individuais"
            }
        }

        if ($linha -match '^\s*ENDWITH\b' -and $withStack.Count -gt 0) {
            [void]$withStack.Pop()
        }

        if (-not $remover) {
            $resultado += $linha
        }
    }

    return $resultado
}

#------------------------------------------------------------------------------
# 26. ELSEIF -> ELSE + IF (VFP9 nao suporta ELSEIF)
#------------------------------------------------------------------------------

function Corrigir-ElseIf {
    param([string[]]$Linhas)

    # Abordagem: single-pass com stack para rastrear nesting de IF/ENDIF
    # Cada entrada no stack = numero de ELSEIFs convertidos nesse bloco IF
    $resultado = @()
    $stack = [System.Collections.Generic.Stack[int]]::new()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaTrim = $linha.Trim().ToUpper()

        # Detecta inicio de IF (exceto linhas de comentario)
        if ($linhaTrim -match '^IF\b' -and -not $linhaTrim.StartsWith("*")) {
            $stack.Push(0)
            $resultado += $linha
            continue
        }

        # Detecta ELSEIF
        if ($linha -match '^(\s*)ELSEIF\b(.*)$') {
            $indent = $Matches[1]
            $condicao = $Matches[2]

            # Substituir ELSEIF por ELSE + IF
            $resultado += "${indent}ELSE"
            $resultado += "${indent}    IF${condicao}"

            # Incrementar contador de ELSEIFs no bloco IF atual
            if ($stack.Count -gt 0) {
                $current = $stack.Pop()
                $stack.Push($current + 1)
            }

            Add-Correcao -Tipo "ELSEIF" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "ELSE + IF${condicao}" -Descricao "VFP9 nao suporta ELSEIF - convertido para ELSE + IF + ENDIF extra"
            continue
        }

        # Detecta ENDIF
        if ($linhaTrim -match '^ENDIF\b' -and -not $linhaTrim.StartsWith("*")) {
            if ($stack.Count -gt 0) {
                $pendentes = $stack.Pop()
                if ($pendentes -gt 0) {
                    # Adicionar N ENDIFs extras ANTES do ENDIF original
                    $indent = $linha -replace '\S.*$', ''
                    for ($j = 0; $j -lt $pendentes; $j++) {
                        $resultado += "${indent}    ENDIF"
                    }
                }
            }
            $resultado += $linha
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# 27. TernÃ¡rio ? : -> IIF() (VFP9 nao suporta operador ternario)
#------------------------------------------------------------------------------

function Corrigir-TernarioParaIIF {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Ignorar comentÃ¡rios
        if ($linha.Trim() -match '^\*|^&&') {
            $resultado += $linha
            continue
        }

        # Detecta padrÃ£o: ISNULL(xxx) ? valor1 : valor2
        # Ou: condicao ? valor1 : valor2 (em atribuiÃ§Ãµes)
        if ($linha -match '(.*=\s*)(.*?)\s+\?\s+(.*?)\s+:\s+(.*)$') {
            $prefixo = $Matches[1]
            $condicao = $Matches[2]
            $valorTrue = $Matches[3]
            $valorFalse = $Matches[4]

            # Verificar se nÃ£o Ã© dentro de string
            if ($condicao -notmatch "^['""]") {
                $novaLinha = "${prefixo}IIF(${condicao}, ${valorTrue}, ${valorFalse})"
                $resultado += $novaLinha
                Add-Correcao -Tipo "TERNARIO_IIF" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "VFP9 nao suporta operador ternario ? : - convertido para IIF()"
                continue
            }
        }

        # PadrÃ£o alternativo: ALLTRIM(ISNULL(xxx) ? "" : xxx)
        if ($linha -match '(.*)(ALLTRIM\()(ISNULL\([^)]+\))\s+\?\s+(""|'''')\s+:\s+([^)]+)(\).*)$') {
            $pre = $Matches[1]
            $fn = $Matches[2]
            $isnullExpr = $Matches[3]
            $valorTrue2 = $Matches[4]
            $valorFalse2 = $Matches[5]
            $pos = $Matches[6]

            $novaLinha = "${pre}${fn}IIF(${isnullExpr}, ${valorTrue2}, ${valorFalse2})${pos}"
            $resultado += $novaLinha
            Add-Correcao -Tipo "TERNARIO_IIF" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $novaLinha.Trim() -Descricao "VFP9 nao suporta operador ternario ? : - convertido para IIF()"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# 28. LOCATE IN alias FOR -> SELECT alias + LOCATE FOR (VFP9 nao suporta LOCATE IN)
#------------------------------------------------------------------------------

function Corrigir-LocateIn {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        # Variante 1: LOCATE IN alias FOR condicao
        if ($linha -match '^(\s*)LOCATE\s+IN\s+(\S+)\s+FOR\s+(.*)$') {
            $indent = $Matches[1]
            $alias = $Matches[2]
            $condicao = $Matches[3]

            $resultado += "${indent}SELECT ${alias}"
            $resultado += "${indent}LOCATE FOR ${condicao}"
            Add-Correcao -Tipo "LOCATE_IN" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "SELECT ${alias} + LOCATE FOR ${condicao}" -Descricao "VFP9 nao suporta LOCATE IN - convertido para SELECT + LOCATE FOR"
            continue
        }

        # Variante 2: LOCATE FOR condicao IN alias  (bug observado em task001/FormDepartamento.prg:1011, 2026-05-14)
        if ($linha -match '^(\s*)LOCATE\s+FOR\s+(.+?)\s+IN\s+(\S+)\s*$') {
            $indent = $Matches[1]
            $condicao = $Matches[2]
            $alias = $Matches[3]

            $resultado += "${indent}SELECT ${alias}"
            $resultado += "${indent}LOCATE FOR ${condicao}"
            Add-Correcao -Tipo "LOCATE_IN" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido "SELECT ${alias} + LOCATE FOR ${condicao}" -Descricao "VFP9 nao suporta clausula IN no LOCATE - convertido para SELECT + LOCATE FOR"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# 29. ShowWindow/WindowType ausentes em Form -> Adicionar (form fecha sem isso)
#------------------------------------------------------------------------------
function Corrigir-ShowWindowAusente {
    param([string[]]$Linhas)

    # Verifica se eh um arquivo Form (DEFINE CLASS ... AS FormBase)
    $ehForm = $false
    $temShowWindow = $false
    $temWindowType = $false
    $linhaDefineClass = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i].Trim()
        if ($linha -match '(?i)^DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase') {
            $ehForm = $true
            $linhaDefineClass = $i
        }
        if ($linha -match '(?i)^\s*ShowWindow\s*=\s*1') {
            $temShowWindow = $true
        }
        if ($linha -match '(?i)^\s*WindowType\s*=\s*\d') {
            $temWindowType = $true
        }
    }

    if (-not $ehForm -or ($temShowWindow -and $temWindowType)) {
        return $Linhas
    }

    # Encontra onde inserir (antes de ControlBox ou apos Caption/AutoCenter)
    $resultado = [System.Collections.ArrayList]::new()
    $inserido = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaTrim = $linha.Trim()

        # Inserir antes de ControlBox = .F. (se existir como propriedade de classe)
        if (-not $inserido -and $linhaTrim -match '(?i)^ControlBox\s*=\s*\.F\.') {
            $indent = if ($linha -match '^(\s+)') { $Matches[1] } else { "`t" }
            if (-not $temShowWindow) {
                [void]$resultado.Add("${indent}ShowWindow = 1")
                Add-Correcao -Tipo "SHOWWINDOW_AUSENTE" -Linha ($i + 1) -Original "(ausente)" -Corrigido "ShowWindow = 1" -Descricao "ShowWindow=1 adicionado (form fecha imediatamente sem isso)"
            }
            if (-not $temWindowType) {
                [void]$resultado.Add("${indent}WindowType = 1")
                Add-Correcao -Tipo "WINDOWTYPE_AUSENTE" -Linha ($i + 1) -Original "(ausente)" -Corrigido "WindowType = 1" -Descricao "WindowType=1 adicionado (form deve ser modal)"
            }
            $inserido = $true
        }

        # Fallback: se nao encontrou ControlBox como propriedade de classe,
        # inserir APOS DataSession = X (propriedade comum em forms com DataSession privada)
        # ou APOS a linha DEFINE CLASS (ultimo recurso)
        if (-not $inserido -and $linhaTrim -match '(?i)^DataSession\s*=\s*\d') {
            [void]$resultado.Add($linha)
            $indent = if ($linha -match '^(\s+)') { $Matches[1] } else { "`t" }
            if (-not $temShowWindow) {
                [void]$resultado.Add("${indent}ShowWindow = 1")
                Add-Correcao -Tipo "SHOWWINDOW_AUSENTE" -Linha ($i + 1) -Original "(ausente)" -Corrigido "ShowWindow = 1" -Descricao "ShowWindow=1 adicionado apos DataSession (form fecha imediatamente sem isso)"
            }
            if (-not $temWindowType) {
                [void]$resultado.Add("${indent}WindowType = 1")
                Add-Correcao -Tipo "WINDOWTYPE_AUSENTE" -Linha ($i + 1) -Original "(ausente)" -Corrigido "WindowType = 1" -Descricao "WindowType=1 adicionado apos DataSession (form deve ser modal)"
            }
            $inserido = $true
            continue
        }

        [void]$resultado.Add($linha)
    }

    # Ultimo fallback: inserir logo apos DEFINE CLASS
    if (-not $inserido -and $linhaDefineClass -ge 0) {
        $resultadoFinal = [System.Collections.ArrayList]::new()
        for ($i = 0; $i -lt $resultado.Count; $i++) {
            [void]$resultadoFinal.Add($resultado[$i])
            if ($i -eq $linhaDefineClass) {
                $indent = "`t"
                if (-not $temShowWindow) {
                    [void]$resultadoFinal.Add("${indent}ShowWindow = 1")
                    Add-Correcao -Tipo "SHOWWINDOW_AUSENTE" -Linha ($i + 2) -Original "(ausente)" -Corrigido "ShowWindow = 1" -Descricao "ShowWindow=1 adicionado apos DEFINE CLASS (form fecha imediatamente sem isso)"
                }
                if (-not $temWindowType) {
                    [void]$resultadoFinal.Add("${indent}WindowType = 1")
                    Add-Correcao -Tipo "WINDOWTYPE_AUSENTE" -Linha ($i + 2) -Original "(ausente)" -Corrigido "WindowType = 1" -Descricao "WindowType=1 adicionado apos DEFINE CLASS (form deve ser modal)"
                }
            }
        }
        return $resultadoFinal.ToArray()
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# BINDEVENT handlers sem LPARAMETERS para eventos que passam parametros
# Eventos VFP que passam parametros obrigatorios:
#   AfterRowColChange(nColIndex)
#   KeyPress(nKeyCode, nShiftAltCtrl)
#   InteractiveChange (sem parametro, mas incluido por seguranca)
# Se o handler nao declara par_, VFP gera "No PARAMETER statement is found"
#------------------------------------------------------------------------------
function Corrigir-BindEventSemParametros {
    param([string[]]$Linhas)

    # Mapa: evento â†’ parametros esperados no handler
    $eventosComParam = @{
        'AfterRowColChange' = 'par_nColIndex'
        'KeyPress'          = 'par_nKeyCode, par_nShiftAltCtrl'
    }

    # Fase 1: Coletar todos os BINDEVENTs com eventos que passam parametros
    $bindHandlers = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)BINDEVENT\s*\(.+?,\s*"(\w+)"\s*,\s*.+?,\s*"(\w+)"\s*\)') {
            $evento = $Matches[1]
            $handler = $Matches[2]
            foreach ($ev in $eventosComParam.Keys) {
                if ($evento -eq $ev) {
                    $bindHandlers[$handler] = @{ Evento = $ev; Params = $eventosComParam[$ev]; LinhaBindEvent = $i }
                }
            }
        }
    }

    if ($bindHandlers.Count -eq 0) {
        return $Linhas
    }

    # Fase 2: Verificar se os handlers tem parametros
    $resultado = [System.Collections.ArrayList]::new()
    $handlersCorrigidos = @{}
    $handlersInjetadosLparam = @{}  # Handlers onde ja injetamos LPARAMETERS na proxima linha (Formsigrepes-style)
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaTrim = $linha.Trim()
        $corrigiu = $false

        # Detecta PROCEDURE HandlerName() sem parametros -> corrige adicionando params
        foreach ($handler in $bindHandlers.Keys) {
            if ($handlersCorrigidos.ContainsKey($handler)) { continue }
            $info = $bindHandlers[$handler]
            if ($linhaTrim -match "(?i)^PROCEDURE\s+$handler\s*\(\s*\)\s*$") {
                $novaLinha = $linha -replace "(?i)(PROCEDURE\s+$handler\s*)\(\s*\)", "`$1($($info.Params))"
                [void]$resultado.Add($novaLinha)
                Add-Correcao -Tipo "BINDEVENT_SEM_PARAMS" -Linha ($i + 1) `
                    -Original $linhaTrim `
                    -Corrigido $novaLinha.Trim() `
                    -Descricao "Handler de $($info.Evento) precisa de LPARAMETERS - VFP passa parametros obrigatorios"
                $handlersCorrigidos[$handler] = $true
                $corrigiu = $true
                break
            }
        }

        # Detecta PROCEDURE HandlerName (SEM parens) â€” Formsigrepes-style
        # Injeta LPARAMETERS como nova linha imediatamente apos, com indent consistente
        if (-not $corrigiu) {
            foreach ($handler in $bindHandlers.Keys) {
                if ($handlersCorrigidos.ContainsKey($handler)) { continue }
                if ($handlersInjetadosLparam.ContainsKey($handler)) { continue }
                $info = $bindHandlers[$handler]
                if ($linhaTrim -match "(?i)^PROCEDURE\s+$handler\s*$") {
                    # Verificar se ja tem LPARAMETERS logo abaixo (evita duplicar)
                    $jaTemLparam = $false
                    for ($j = $i + 1; $j -lt [Math]::Min($i + 3, $Linhas.Count); $j++) {
                        if ($Linhas[$j].Trim() -match '(?i)^LPARAMETERS\s+par_') {
                            $jaTemLparam = $true
                            break
                        }
                    }
                    if (-not $jaTemLparam) {
                        # Detectar indent do proximo LOCAL/comando
                        $indent = "        "  # default 8 espacos
                        for ($j = $i + 1; $j -lt [Math]::Min($i + 5, $Linhas.Count); $j++) {
                            if ($Linhas[$j] -match '^(\s+)\S') {
                                $indent = $Matches[1]
                                break
                            }
                        }
                        [void]$resultado.Add($linha)
                        [void]$resultado.Add("${indent}LPARAMETERS $($info.Params)")
                        Add-Correcao -Tipo "BINDEVENT_LPARAM_INJETADO" -Linha ($i + 2) `
                            -Original "(LPARAMETERS ausente em handler bindado a $($info.Evento))" `
                            -Corrigido "${indent}LPARAMETERS $($info.Params)" `
                            -Descricao "Injetado LPARAMETERS em '$handler' (handler de $($info.Evento) sem params gera 'No PARAMETER statement is found')"
                        $handlersInjetadosLparam[$handler] = $true
                        $corrigiu = $true
                        break
                    }
                }
            }
        }

        if (-not $corrigiu) {
            [void]$resultado.Add($linha)
        }
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #112: KeyPress handler de LOOKUP sem guard 13/9/115
# Detecta PROCEDURE Validar* / PROCEDURE Abrir* bindada a KeyPress que abre
# FormBuscaAuxiliar (via CREATEOBJECT). Injeta guard imediatamente apos
# LPARAMETERS: IF par_nKeyCode != 13 AND != 9 AND != 115 / RETURN / ENDIF
# Sem guard, picker abre a cada tecla digitada (UX quebrada).
# Bug: Formsigrepes.prg (2026-07-02, Erro18): 24 handlers de lookup sem guard.
#------------------------------------------------------------------------------
function Corrigir-KeyPressGuardLookup {
    param([string[]]$Linhas)

    # Fase 1: coletar handlers bindados a KeyPress
    $keyPressHandlers = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)BINDEVENT\s*\(.+?,\s*"KeyPress"\s*,\s*.+?,\s*"(\w+)"\s*\)') {
            $keyPressHandlers[$Matches[1]] = $true
        }
    }
    if ($keyPressHandlers.Count -eq 0) { return $Linhas }

    # Fase 2: para cada handler, ver se abre FormBuscaAuxiliar E se ja tem guard
    # Se abre picker E nao tem guard, injetar apos LPARAMETERS
    $resultado = [System.Collections.ArrayList]::new()
    $procIdxCache = @{}   # handler -> {start=idx, end=idx, hasPicker=bool, hasGuard=bool, lparamIdx=idx}

    # Scan sequencial: identificar cada PROCEDURE e mapear corpo
    $currentHandler = ""
    $procStart = -1
    $procHasPicker = $false
    $procHasGuard = $false
    $procLparamIdx = -1

    function Test-HandlerRelevant($name) {
        # Considera todos os handlers KeyPress cujo body abre FormBuscaAuxiliar
        # (padrao Validar*/Abrir*/Buscar* usual)
        return $true
    }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $trim = $linha.Trim()
        if ($trim -match '(?i)^PROCEDURE\s+(\w+)') {
            # Salvar handler anterior se relevante
            if ($currentHandler -ne "" -and $keyPressHandlers.ContainsKey($currentHandler)) {
                $procIdxCache[$currentHandler] = @{
                    Start = $procStart
                    End = $i - 1
                    HasPicker = $procHasPicker
                    HasGuard = $procHasGuard
                    LparamIdx = $procLparamIdx
                }
            }
            $currentHandler = $Matches[1]
            $procStart = $i
            $procHasPicker = $false
            $procHasGuard = $false
            $procLparamIdx = -1
        } elseif ($trim -match '(?i)^ENDPROC') {
            if ($currentHandler -ne "" -and $keyPressHandlers.ContainsKey($currentHandler)) {
                $procIdxCache[$currentHandler] = @{
                    Start = $procStart
                    End = $i
                    HasPicker = $procHasPicker
                    HasGuard = $procHasGuard
                    LparamIdx = $procLparamIdx
                }
            }
            $currentHandler = ""
        } elseif ($currentHandler -ne "" -and $keyPressHandlers.ContainsKey($currentHandler)) {
            if ($trim -match '(?i)^LPARAMETERS\s+par_nKeyCode') {
                $procLparamIdx = $i
            } elseif ($trim -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
                $procHasPicker = $true
            } elseif ($trim -match 'par_nKeyCode\s*!=\s*13\s+AND\s+par_nKeyCode\s*!=\s*9\s+AND\s+par_nKeyCode\s*!=\s*115') {
                $procHasGuard = $true
            } elseif ($trim -match 'par_nKeyCode\s*=\s*13\s+OR\s+par_nKeyCode\s*=\s*9\s+OR\s+par_nKeyCode\s*=\s*115') {
                $procHasGuard = $true
            }
        }
    }

    # Fase 3: injetar guard nos handlers relevantes
    $guardInjectAfter = @{}  # linha index -> lista de linhas para injetar depois dela
    foreach ($handler in $procIdxCache.Keys) {
        $info = $procIdxCache[$handler]
        if (-not $info.HasPicker) { continue }   # so injeta em handler que abre picker
        if ($info.HasGuard) { continue }         # ja tem guard
        if ($info.LparamIdx -lt 0) { continue }  # sem LPARAMETERS (pattern #30 fix primeiro)
        # Detectar indent do LPARAMETERS
        $lparamLinha = $Linhas[$info.LparamIdx]
        $indent = ""
        if ($lparamLinha -match '^(\s+)') { $indent = $Matches[1] }
        $guardInjectAfter[$info.LparamIdx] = @(
            "${indent}IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115"
            "${indent}    RETURN"
            "${indent}ENDIF"
        )
        Add-Correcao -Tipo "KEYPRESS_GUARD_LOOKUP" -Linha ($info.LparamIdx + 2) `
            -Original "(guard 13/9/115 ausente em handler de lookup KeyPress)" `
            -Corrigido "IF par_nKeyCode != 13 AND != 9 AND != 115 / RETURN / ENDIF" `
            -Descricao "Handler '$handler' abre FormBuscaAuxiliar sem guard Enter/Tab/F4 - Pattern #112 injetou guard (picker nao abre mais a cada tecla)"
    }

    # Fase 4: reconstruir array com injecoes
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        [void]$resultado.Add($Linhas[$i])
        if ($guardInjectAfter.ContainsKey($i)) {
            foreach ($novaLinha in $guardInjectAfter[$i]) {
                [void]$resultado.Add($novaLinha)
            }
        }
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #115: SigCdGcr tem coluna 'descrs' (com 'r'), NAO 'descs'.
# Migrador confunde com SigCdGpr/SigCdLin/SigCdCol que legitimamente tem 'descs'.
# Fase 1: identifica cursores derivados de SigCdGcr (via SQLEXEC ou FormBuscaAuxiliar Init).
# Fase 2: em qualquer linha que contenha SigCdGcr E descs, ou em cursor derivado, corrige.
# Fase 3: dentro do escopo do AbrirBusca* que abre FormBuscaAuxiliar sobre SigCdGcr,
#         corrige mAddColuna("descs") e ALLTRIM(descs) apos SELECT (cursor).
# Bug em FormSIGREAEG/FormSIGREEGG/FormSigReCsp/Formsigreegp (2026-07-02, Erro21).
#------------------------------------------------------------------------------
function Corrigir-SigCdGcrDescrsColuna {
    param([string[]]$Linhas)

    # Fase 1: identificar cursores derivados de SigCdGcr
    $cursoresGcr = @{}  # cursorName -> $true
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        # Padrao SQLEXEC: SELECT ... FROM SigCdGcr ... "cursor_X"
        # As chamadas geralmente sao multi-linha; olhar 2 linhas a frente para o cursor destino
        if ($linha -match '(?i)FROM\s+SigCdGcr\b') {
            # Buscar cursor destino nas proximas 3 linhas
            for ($j = $i; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)"(cursor_4c_\w+)"\s*\)') {
                    $cursoresGcr[$Matches[1]] = $true
                    break
                }
            }
        }
        # Padrao FormBuscaAuxiliar: CREATEOBJECT("FormBuscaAuxiliar", ..., "SigCdGcr", <cursor>, ...)
        if ($linha -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
            # As chamadas sao multi-linha; olhar ate 3 linhas a frente
            for ($j = $i; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)"SigCdGcr"\s*,\s*(\w+)') {
                    # cursor pode ser variavel (loc_cCursor) ou string literal
                    $cursorArg = $Matches[1]
                    if ($cursorArg -match '(?i)^loc_') {
                        # Variavel: buscar assign na PROCEDURE atual (backward search)
                        for ($k = $j; $k -ge [Math]::Max(0, $j - 30); $k--) {
                            if ($Linhas[$k] -match "(?i)$cursorArg\s*=\s*`"(cursor_\w+)`"") {
                                $cursoresGcr[$Matches[1]] = $true
                                break
                            }
                        }
                    }
                    break
                }
                if ($Linhas[$j] -match '(?i)"SigCdGcr"\s*,\s*"(cursor_\w+)"') {
                    $cursoresGcr[$Matches[1]] = $true
                    break
                }
            }
        }
    }

    # Fase 2 + 3: corrigir descs -> descrs em contextos SigCdGcr
    $resultado = [System.Collections.ArrayList]::new()
    $inSigCdGcrBusca = $false  # dentro de bloco AbrirBusca* que abre SigCdGcr
    $procBraceDepth = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Rastreio de bloco AbrirBusca sobre SigCdGcr (para corrigir mAddColuna)
        if ($linha -match '(?i)^\s*PROCEDURE\s+\w+') {
            $inSigCdGcrBusca = $false
        }
        if ($linha -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
            # Olhar frente por "SigCdGcr"
            for ($j = $i; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)"SigCdGcr"') {
                    $inSigCdGcrBusca = $true
                    break
                }
            }
        }
        if ($linha -match '(?i)^\s*loc_oBusca\.Release\s*\(') {
            $inSigCdGcrBusca = $false
        }

        # (a) linha que mencione SigCdGcr E descs -> corrigir
        if ($linha -match '(?i)SigCdGcr' -and $linha -match '(?i)\bdescs\b') {
            $linha = $linha -replace '(?i)\bdescs\b', 'descrs'
        }

        # (b) referencia a cursor.descs para cursor derivado de SigCdGcr
        foreach ($cursor in $cursoresGcr.Keys) {
            $linha = $linha -replace "(?i)($cursor)\.descs\b", "`$1.descrs"
        }

        # (c) dentro de bloco AbrirBusca* de SigCdGcr, corrigir mAddColuna("descs" ...)
        if ($inSigCdGcrBusca) {
            $linha = $linha -replace '(?i)mAddColuna\s*\(\s*"descs"', 'mAddColuna("descrs"'
        }

        # (d) linhas ALLTRIM(descs) apos SELECT (cursor) de SigCdGcr
        # Heuristica: se linha anterior era `SELECT (algum_cursor_de_SigCdGcr)`, corrigir ALLTRIM(descs) na proxima
        if ($i -gt 0) {
            $linhaAnterior = $Linhas[$i - 1]
            foreach ($cursor in $cursoresGcr.Keys) {
                if ($linhaAnterior -match "(?i)SELECT\s+\(\s*(loc_cCursor|`"$cursor`")\s*\)" -or `
                    $linhaAnterior -match "(?i)SELECT\s+$cursor\b") {
                    if ($linha -match '(?i)ALLTRIM\s*\(\s*descs\s*\)') {
                        $linha = $linha -replace '(?i)ALLTRIM\s*\(\s*descs\s*\)', 'ALLTRIM(descrs)'
                    }
                }
            }
        }

        if ($linha -ne $original) {
            Add-Correcao -Tipo "SIGCDGCR-DESCRS-COL" -Linha ($i + 1) `
                -Original $original.Trim() `
                -Corrigido $linha.Trim() `
                -Descricao "SigCdGcr tem coluna 'descrs' (com r), NAO 'descs' - Pattern #115 corrigiu"
        }
        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #114: Handler de validacao com MsgAviso("...encontrada") antes de
# THIS.AbrirBusca<X>() â€” UX quebrada: user ve dialog "nao encontrada" antes
# do picker abrir. Fix: remover MsgAviso + clear-field, deixar apenas AbrirBusca.
# Antes do fix, user tinha 2 modais em sequencia (Aviso -> OK -> Picker) e o
# valor digitado era limpo antes do picker abrir (perdia o LIKE prefix).
# Bug em FormSIGREADS.prg (2026-07-02, Erro20) + 49 forms com mesmo padrao.
#------------------------------------------------------------------------------
function Corrigir-MsgAvisoAntesDoPicker {
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]::new()
    $i = 0
    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]

        # Detecta MsgAviso("...encontrad...", "...") ou similar (single OU multi-linha)
        if ($linha -match '(?i)^\s*MsgAviso\s*\(\s*["\[].*encontrad') {
            # v2 (2026-07-21): detecta fim de MsgAviso multi-linha (continuation `;`)
            # Linha inicial "MsgAviso(...)" pode ter ; no fim; segue continuando ate
            # encontrar linha SEM `;` no fim, que eh a ultima do statement MsgAviso.
            $idxMsgAvisoEnd = $i
            while ($idxMsgAvisoEnd -lt ($Linhas.Count - 1) -and $Linhas[$idxMsgAvisoEnd] -match ';\s*$') {
                $idxMsgAvisoEnd++
            }

            # Olhar ate 5 linhas apos o fim do MsgAviso por THIS.AbrirBusca<X>()
            $achouAbrirBusca = -1
            for ($j = $idxMsgAvisoEnd + 1; $j -lt [Math]::Min($idxMsgAvisoEnd + 6, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)^\s*THIS\.(?:AbrirBusca|AbrirLookup)\w+\s*\(') {
                    $achouAbrirBusca = $j
                    break
                }
                # Aceita linhas de clear-field entre MsgAviso e AbrirBusca
                if ($Linhas[$j] -match '(?i)^\s*[\w.\[\]]+\.Value\s*=\s*(""|SPACE\()') {
                    continue
                }
                # Aceita linhas em branco
                if ($Linhas[$j].Trim() -eq "") {
                    continue
                }
                # Qualquer outra coisa nao qualifica (nao eh o anti-padrao)
                break
            }

            if ($achouAbrirBusca -gt 0) {
                # Registra correcao
                $multiLinha = if ($idxMsgAvisoEnd -gt $i) { " (multi-linha $($idxMsgAvisoEnd - $i + 1)L)" } else { "" }
                Add-Correcao -Tipo "MSGAVISO-ANTES-PICKER" -Linha ($i + 1) `
                    -Original $linha.Trim() `
                    -Corrigido "(MsgAviso$multiLinha + clear-field removidos)" `
                    -Descricao "MsgAviso redundante antes de THIS.AbrirBusca handler - Pattern #114 v3 (AbrirBusca OU AbrirLookup, multi-linha via continuation `;`)"

                # Detectar indent da linha MsgAviso para adicionar comentario
                $indent = ""
                if ($linha -match '^(\s+)') { $indent = $Matches[1] }
                [void]$resultado.Add("${indent}*-- MsgAviso + clear-field removidos (Pattern #114): abrir picker direto preserva valor digitado para LIKE prefix")

                # Pula MsgAviso (todas as linhas do statement multi-linha) e clear-field ate chegar no AbrirBusca (mantido)
                $i = $achouAbrirBusca
                continue
            }
        }

        [void]$resultado.Add($linha)
        $i++
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #113: REPORT cmg_4c_Botoes com Buttons(N).Left + Width transbordando CommandGroup.Width
# Formsigrepes-like: CommandGroup Width=273, Buttons Width=65, Lefts=5/80/155/230 (inc 75)
# ends em 295 > 273 -> Encerrar renderiza cortado. Fix: recalcular Lefts com gap=2 -> 5/72/139/206.
# Bug: Formsigrepes.prg (2026-07-02, Erro19).
#------------------------------------------------------------------------------
function Corrigir-CmgReportButtonsOverflow {
    param([string[]]$Linhas)

    # Detectar bloco AddObject("cmg_4c_Botoes", "CommandGroup") + coletar Width
    $cmgWidth = -1
    $cmgFound = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if (-not $cmgFound -and $linha -match '(?i)AddObject\s*\(\s*"cmg_4c_Botoes"') {
            $cmgFound = $true
            continue
        }
        if ($cmgFound -and $linha -match '(?i)^\s*\.Width\s*=\s*(\d+)') {
            $cmgWidth = [int]$Matches[1]
            break
        }
        if ($cmgFound -and $linha -match '(?i)^\s*ENDWITH\s*$') {
            break  # saiu do WITH do CommandGroup sem achar Width
        }
    }
    if ($cmgWidth -lt 0) { return $Linhas }

    # Coletar Left/Width de Buttons(1..4) â€” mapa: buttonIdx -> @{LeftLinha=idx, LeftVal=n, WidthLinha=idx, WidthVal=n}
    $buttons = @{}
    $currentBtn = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)WITH\s+.+cmg_4c_Botoes\.Buttons\(\s*(\d+)\s*\)') {
            $currentBtn = [int]$Matches[1]
            if (-not $buttons.ContainsKey($currentBtn)) {
                $buttons[$currentBtn] = @{ LeftLinha = -1; LeftVal = -1; WidthLinha = -1; WidthVal = -1 }
            }
            continue
        }
        if ($currentBtn -gt 0) {
            if ($linha -match '(?i)^\s*\.Left\s*=\s*(\d+)') {
                $buttons[$currentBtn].LeftLinha = $i
                $buttons[$currentBtn].LeftVal = [int]$Matches[1]
            } elseif ($linha -match '(?i)^\s*\.Width\s*=\s*(\d+)') {
                $buttons[$currentBtn].WidthLinha = $i
                $buttons[$currentBtn].WidthVal = [int]$Matches[1]
            } elseif ($linha -match '(?i)^\s*ENDWITH\s*$') {
                $currentBtn = 0
            }
        }
    }

    # Verificar se algum Button transborda
    $maxEnd = 0
    $btnWidthCanon = -1
    foreach ($idx in @(1, 2, 3, 4)) {
        if (-not $buttons.ContainsKey($idx)) { return $Linhas }
        $b = $buttons[$idx]
        if ($b.LeftLinha -lt 0 -or $b.WidthLinha -lt 0) { return $Linhas }
        $endX = $b.LeftVal + $b.WidthVal
        if ($endX -gt $maxEnd) { $maxEnd = $endX }
        if ($btnWidthCanon -lt 0) { $btnWidthCanon = $b.WidthVal }
    }
    if ($maxEnd -le $cmgWidth) { return $Linhas }   # nao transborda -> nada a fazer

    # Recalcular Lefts: usar Buttons(1).Width como canonic
    $btnW = $buttons[1].WidthVal
    $totalBtn = 4 * $btnW
    $freeSpace = $cmgWidth - $totalBtn - 5  # 5 = margem esquerda
    if ($freeSpace -lt 3) { return $Linhas }   # nao ha como caber
    $gap = [Math]::Floor($freeSpace / 3)
    if ($gap -lt 1) { $gap = 1 }

    $novosLefts = @{
        1 = 5
        2 = 5 + $btnW + $gap
        3 = 5 + 2 * ($btnW + $gap)
        4 = 5 + 3 * ($btnW + $gap)
    }

    # Aplicar substituicoes
    $resultado = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linhaCorrigida = $Linhas[$i]
        foreach ($idx in @(1, 2, 3, 4)) {
            if ($buttons[$idx].LeftLinha -eq $i) {
                $original = $linhaCorrigida
                $linhaCorrigida = $linhaCorrigida -replace '(?i)(\.Left\s*=\s*)\d+', "`${1}$($novosLefts[$idx])"
                Add-Correcao -Tipo "CMG-REPORT-BTN-OVERFLOW" -Linha ($i + 1) `
                    -Original $original.Trim() `
                    -Corrigido $linhaCorrigida.Trim() `
                    -Descricao "cmg_4c_Botoes.Buttons($idx).Left transbordava CommandGroup.Width=$cmgWidth - Pattern #113 recalculou Left=$($novosLefts[$idx]) (gap $gap)"
            }
        }
        [void]$resultado.Add($linhaCorrigida)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Aspas duplicadas com EscaparSQL/FormatarDataSQL
# EscaparSQL() retorna 'valor' (com aspas), FormatarDataSQL() retorna 'YYYY-MM-DD'
# Detecta padroes como: campo = '" + EscaparSQL(x) + "'" que geram ''valor''
#------------------------------------------------------------------------------
function Corrigir-AspasDuplicadasSQL {
    <#
    .SYNOPSIS
    Remove aspas duplicadas ao redor de EscaparSQL()/FormatarDataSQL()

    .DESCRIPTION
    Estas funcoes JA retornam o valor com aspas simples ('valor').
    Quando o codigo adiciona aspas extras, gera SQL invalido: ''valor''

    EXEMPLO (problema):
        "WHERE campo = '" + EscaparSQL(val) + "'"    gera: campo = ''valor''
    EXEMPLO (corrigido):
        "WHERE campo = " + EscaparSQL(val)            gera: campo = 'valor'

    Estrategia: substituir  '" + EscaparSQL(  por  " + EscaparSQL(
                e           ) + "'"           por  )
    #>
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]@()

    # Strings de busca/substituicao pre-construidas (evita problemas de escape)
    $dq = [char]34   # aspas dupla "
    $sq = [char]39   # aspas simples '

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Detecta se a linha contem EscaparSQL ou FormatarDataSQL
        if ($linha -match "(EscaparSQL|FormatarDataSQL)\s*\(") {

            foreach ($func in @("EscaparSQL", "FormatarDataSQL")) {
                # Passo 1: Remove aspa simples ANTES do " + Func(
                # Busca:   '" + Func(    ou    ' " + Func(
                # Troca por:  " + Func(
                $busca1  = "${sq}${dq} + ${func}("
                $troca1  = "${dq} + ${func}("
                $linha = $linha.Replace($busca1, $troca1)

                # Passo 2: Para cada Func(xxx), encontrar o ) e remover  + "'" depois
                $pos = 0
                while (($idx = $linha.IndexOf("${func}(", $pos)) -ge 0) {
                    # Encontra o ) correspondente
                    $parenCount = 0
                    $j = $idx + $func.Length
                    while ($j -lt $linha.Length) {
                        if ($linha[$j] -eq [char]40) { $parenCount++ }      # (
                        elseif ($linha[$j] -eq [char]41) {                   # )
                            $parenCount--
                            if ($parenCount -eq 0) { break }
                        }
                        $j++
                    }
                    # $j aponta para o ) de fechamento
                    if ($j -lt $linha.Length) {
                        $resto = $linha.Substring($j + 1)
                        $restoTrim = $resto.TrimStart()
                        # Caso A: termina com  + "'"  (string so com aspa simples)
                        # Em VFP:  + "'"  eh  operador + string_contendo_aspa_simples
                        $sufixoFinal = "+ ${dq}${sq}${dq}"
                        # Caso B: continua com  + "' AND "  ou  + "' xxx "  (aspa simples no inicio de string)
                        $sufixoCont = "+ ${dq}${sq}"
                        if ($restoTrim.StartsWith($sufixoFinal) -and ($restoTrim.Length -eq $sufixoFinal.Length -or [char]::IsWhiteSpace($restoTrim[$sufixoFinal.Length]) -or $restoTrim[$sufixoFinal.Length] -eq [char]13 -or $restoTrim[$sufixoFinal.Length] -eq [char]10)) {
                            # Remove  + "'"  inteiro (final de expressao)
                            $linha = $linha.Substring(0, $j + 1) + $restoTrim.Substring($sufixoFinal.Length)
                        }
                        elseif ($restoTrim.StartsWith($sufixoCont)) {
                            # Remove  + "'  e substitui por  + "  (aspa simples dentro de string com conteudo)
                            $sufixoNovo = "+ ${dq}"
                            $linha = $linha.Substring(0, $j + 1) + " " + $sufixoNovo + $restoTrim.Substring($sufixoCont.Length)
                        }
                    }
                    $pos = $j + 1
                    if ($pos -ge $linha.Length) { break }
                }
            }
        }

        if ($linha -ne $original) {
            Add-Correcao -Tipo "ASPAS_DUPLICADAS_SQL" -Linha ($i + 1) -Original $original.Trim() -Corrigido $linha.Trim() -Descricao "EscaparSQL/FormatarDataSQL JA incluem aspas - aspas extras removidas"
        }

        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #32: Self-assignment de objetos (THIS.obj = THIS.obj) causa erro VFP9
#------------------------------------------------------------------------------

function Corrigir-SelfAssignmentObjeto {
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]::new()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Detectar: THIS.xxx = THIS.xxx (self-assignment)
        if ($linha -match "^\s*THIS\.(\w+)\s*=\s*THIS\.\1\s*$") {
            $propName = $Matches[1]
            # Comentar a linha (remover)
            $linha = "			*-- REMOVIDO (self-assignment causa erro VFP9): $($original.Trim())"
            Add-Correcao -Tipo "SELF_ASSIGNMENT_OBJETO" -Linha ($i + 1) -Original $original.Trim() -Corrigido "(removido)" -Descricao "Self-assignment THIS.$propName = THIS.$propName causa 'is a method, event, or object'"
        }

        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #33: VariÃ¡veis legadas do Framework (_EMPR, _EMPRESA, pEmp)
# Substitui por go_4c_Sistema.cCodEmpresa
#------------------------------------------------------------------------------

function Corrigir-VariaveisLegadasFramework {
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]::new()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Pula comentarios
        if ($linha -match "^\s*\*") {
            [void]$resultado.Add($linha)
            continue
        }

        # Substitui _Empr (case insensitive) por go_4c_Sistema.cCodEmpresa
        # Mas NAO dentro de strings [...] ou "..." e NAO em TYPE("_EMPR")
        if ($linha -match "(?i)\b_Empr\b" -and $linha -notmatch "(?i)TYPE\s*\(\s*[`"']_EMPR") {
            # Substituir apenas fora de strings SQL [...] - detectar contexto
            # Pattern: ALLTRIM(_Empr) ou + _Empr + ou = _Empr
            $linha = $linha -replace "(?i)\bALLTRIM\s*\(\s*_Empr\s*\)", "ALLTRIM(go_4c_Sistema.cCodEmpresa)"
            $linha = $linha -replace "(?i)(?<![`"'\[])\b_Empr\b(?![`"'\]])", "go_4c_Sistema.cCodEmpresa"
        }

        if ($linha -ne $original) {
            Add-Correcao -Tipo "VARIAVEL_LEGADA_FRAMEWORK" -Linha ($i + 1) -Original $original.Trim() -Corrigido $linha.Trim() -Descricao "_EMPR substituido por go_4c_Sistema.cCodEmpresa"
        }

        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #34: ISEMPTY() nao existe em VFP9 - substituir por EMPTY()
# VFP tenta resolver como DO isempty.prg e gera erro
#------------------------------------------------------------------------------

function Corrigir-IsEmptyParaEmpty {
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]::new()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Pula comentarios
        if ($linha -match "^\s*\*") {
            [void]$resultado.Add($linha)
            continue
        }

        # Substitui ISEMPTY( por EMPTY( (case insensitive)
        if ($linha -match "(?i)\bISEMPTY\s*\(") {
            $linha = $linha -replace "(?i)\bISEMPTY\s*\(", "EMPTY("
        }

        if ($linha -ne $original) {
            Add-Correcao -Tipo "ISEMPTY_NAO_EXISTE" -Linha ($i + 1) -Original $original.Trim() -Corrigido $linha.Trim() -Descricao "ISEMPTY() substituido por EMPTY() (ISEMPTY nao existe em VFP9)"
        }

        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #35: this_cMensagemErro ausente em Form que herda de FormBase
# FormBase NAO tem this_cMensagemErro (so BusinessBase tem).
# Se o Form usa THIS.this_cMensagemErro, deve declarar a propriedade.
#------------------------------------------------------------------------------
function Fix-MensagemErroAusente {
    param([string[]]$linhas)
    $resultado = [System.Collections.Generic.List[string]]::new($linhas.Length)
    $resultado.AddRange($linhas)

    # Verificar se eh Form (herda de FormBase)
    $herdaFormBase = $false
    $temPropriedade = $false
    $usaPropriedade = $false
    $linhaClassDef = -1

    for ($i = 0; $i -lt $linhas.Count; $i++) {
        if ($linhas[$i] -imatch "^\s*DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase") {
            $herdaFormBase = $true
            $linhaClassDef = $i
        }
        if ($linhas[$i] -imatch "^\s*this_cMensagemErro\s*=") {
            $temPropriedade = $true
        }
        if ($linhas[$i] -imatch "THIS\.this_cMensagemErro") {
            $usaPropriedade = $true
        }
    }

    if ($herdaFormBase -and $usaPropriedade -and !$temPropriedade -and $linhaClassDef -ge 0) {
        # Encontrar primeira linha de propriedade apos DEFINE CLASS
        $insertAt = $linhaClassDef + 1
        for ($j = $linhaClassDef + 1; $j -lt $linhas.Count; $j++) {
            if ($linhas[$j] -imatch "^\s*this_\w+\s*=" -or $linhas[$j] -imatch "^\s*\w+\s*=\s*") {
                $insertAt = $j
                break
            }
        }
        $resultado.Insert($insertAt, "    this_cMensagemErro = """"")
        Add-Correcao -Tipo "MENSAGEMERRO_AUSENTE" -Linha ($insertAt + 1) -Original "(ausente)" -Corrigido 'this_cMensagemErro = ""' -Descricao "Propriedade this_cMensagemErro adicionada (NAO herdada de FormBase, necessaria para CATCH blocks)"
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #36: REPORT FORM TO FILE com expressao inline
# VFP9 nao aceita expressoes inline nem name expression (var) em TO FILE
# Deve usar macro expansion &var
#------------------------------------------------------------------------------
function Fix-ReportFormToFile {
    param([string[]]$linhas)
    $resultado = [System.Collections.Generic.List[string]]::new($linhas.Length)

    for ($i = 0; $i -lt $linhas.Count; $i++) {
        $linha = $linhas[$i]
        $original = $linha

        # Detecta: REPORT FORM xxx TO FILE <expressao_complexa> TYPE
        # Onde expressao_complexa contem + ou ( ou funcoes
        if ($linha -imatch "REPORT\s+FORM\s+\w+\s+TO\s+FILE\s+(.+?)\s+TYPE" -and $Matches[1] -match "[\+\(]") {
            $expr = $Matches[1].Trim()
            # Se ja eh macro &var, ignorar
            if ($expr -notmatch "^&") {
                $varName = "loc_cArqReport"
                # Inserir LOCAL + atribuicao antes da linha
                $indent = if ($linha -match "^(\s+)") { $Matches[1] } else { "        " }
                $resultado.Add("${indent}LOCAL $varName")
                $resultado.Add("${indent}$varName = $expr")
                $linha = $linha -replace [regex]::Escape($expr), "&$varName"
                Add-Correcao -Tipo "REPORT_FORM_INLINE" -Linha ($i + 1) -Original $original.Trim() -Corrigido $linha.Trim() -Descricao "REPORT FORM TO FILE: expressao inline convertida para macro &var"
            }
        }

        [void]$resultado.Add($linha)
    }

    return $resultado.ToArray()
}

#------------------------------------------------------------------------------
# Pattern #37/#38: Propriedades VFP9 inexistentes em controles
#------------------------------------------------------------------------------
function Corrigir-PropriedadesInexistentesControles {
    <#
    .SYNOPSIS
    Remove propriedades que NAO existem em controles VFP9 especificos

    .DESCRIPTION
    Propriedades que Claude gera incorretamente:
    - ComboBox.NumberOfElements (nao existe em VFP9)
    - Grid.Panel (nao existe em VFP9)
    - Grid.SplitBar (nao existe em VFP9)
    - ComboBox.Sorted (nao existe em VFP9 ComboBox via AddObject)
    - PageFrame.FontName (nao existe em PageFrame VFP9 - definir nas Pages)
    - PageFrame.FontSize (nao existe em PageFrame VFP9 - definir nas Pages)
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $propriedadesInvalidas = @(
        'NumberOfElements',
        '\.Panel\s*=',
        '\.SplitBar\s*=',
        'pgf_\w+\.FontName\s*=',
        'pgf_\w+\.FontSize\s*='
    )

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $remover = $false

        foreach ($prop in $propriedadesInvalidas) {
            if ($linha -match "\.$prop") {
                $propName = if ($prop -match '(\w+)') { $Matches[1] } else { $prop }
                Add-Correcao -Tipo "PROPRIEDADE_INEXISTENTE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "Propriedade $propName nao existe em VFP9"
                $remover = $true
                break
            }
        }

        if (-not $remover) {
            $resultado += $linha
        }
    }

    return $resultado
}

#------------------------------------------------------------------------------
# Pattern 39: MESSAGEBOX direto -> funcoes messages.prg
#------------------------------------------------------------------------------
function Corrigir-BindEventValidParaLostFocus {
    <#
    .SYNOPSIS
    Substitui BINDEVENT com "Valid" por "LostFocus" em TextBox/ComboBox

    .DESCRIPTION
    BINDEVENT com evento "Valid" nao dispara de forma confiavel em TextBox/ComboBox.
    Usar "LostFocus" ao inves.
    #>
    param([string[]]$Linhas)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*\*') { continue }
        if ($linha -match '(?i)BINDEVENT\(.+?(txt_|cbo_|cmb_).+?,\s*"Valid"\s*,') {
            $novaLinha = $linha -replace '"Valid"', '"LostFocus"'
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "BINDEVENT_VALID_TO_LOSTFOCUS" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao 'BINDEVENT "Valid" -> "LostFocus" (Valid nao dispara em TextBox)'
                $Linhas[$i] = $novaLinha
            }
        }
    }

    return $Linhas
}

function Corrigir-MessageBoxDireto {
    <#
    .SYNOPSIS
    Substitui MESSAGEBOX() direto por funcoes de messages.prg (MsgInfo/MsgAviso/MsgErro)

    .DESCRIPTION
    MESSAGEBOX direto bloqueia o pipeline de testes automatizados.
    Substituir por MsgInfo (icone 64), MsgAviso (icone 48), MsgErro (icone 16).
    NAO substitui MESSAGEBOX com retorno atribuido (ex: loc_nResp = MESSAGEBOX(...))
    NAO substitui MESSAGEBOX com icone 4/36 (confirmacao Sim/Nao) pois MsgConfirma retorna .T./.F.
    #>
    param([string[]]$Linhas)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Ignorar linhas comentadas
        if ($linha -match '^\s*\*') { continue }
        if ($linha -match '^\s*&&') { continue }

        # Ignorar MESSAGEBOX com retorno atribuido (ex: loc_nResp = MESSAGEBOX)
        if ($linha -match '=\s*MESSAGEBOX\(') { continue }

        # Ignorar MESSAGEBOX com confirmacao (icone 4, 36, 4+32, etc)
        if ($linha -match 'MESSAGEBOX\(.+?,\s*(4|36|4\s*\+)') { continue }

        # Substituir MESSAGEBOX informativo (icone 64)
        if ($linha -match '(?i)^\s*MESSAGEBOX\((.+?),\s*64\s*,\s*""\s*\)\s*$') {
            $msg = $Matches[1]
            $novaLinha = $linha -replace '(?i)MESSAGEBOX\(.+?,\s*64\s*,\s*""\s*\)', "MsgInfo($msg)"
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "MESSAGEBOX_TO_MSG" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao "MESSAGEBOX(msg,64) -> MsgInfo(msg)"
                $Linhas[$i] = $novaLinha
            }
        }
        # Substituir MESSAGEBOX aviso (icone 48)
        elseif ($linha -match '(?i)^\s*MESSAGEBOX\((.+?),\s*48\s*,\s*""\s*\)\s*$') {
            $msg = $Matches[1]
            $novaLinha = $linha -replace '(?i)MESSAGEBOX\(.+?,\s*48\s*,\s*""\s*\)', "MsgAviso($msg)"
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "MESSAGEBOX_TO_MSG" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao "MESSAGEBOX(msg,48) -> MsgAviso(msg)"
                $Linhas[$i] = $novaLinha
            }
        }
        # Substituir MESSAGEBOX erro (icone 16) com titulo vazio
        elseif ($linha -match '(?i)^\s*MESSAGEBOX\((.+?),\s*16\s*,\s*""\s*\)\s*$') {
            $msg = $Matches[1]
            $novaLinha = $linha -replace '(?i)MESSAGEBOX\(.+?,\s*16\s*,\s*""\s*\)', "MsgErro($msg)"
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "MESSAGEBOX_TO_MSG" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao "MESSAGEBOX(msg,16) -> MsgErro(msg)"
                $Linhas[$i] = $novaLinha
            }
        }
        # Substituir MESSAGEBOX erro (icone 16) com titulo "Erro"
        elseif ($linha -match '(?i)^\s*MESSAGEBOX\((.+?),\s*16\s*,\s*"Erro"\s*\)\s*$') {
            $msg = $Matches[1]
            $novaLinha = $linha -replace '(?i)MESSAGEBOX\(.+?,\s*16\s*,\s*"Erro"\s*\)', "MsgErro($msg)"
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "MESSAGEBOX_TO_MSG" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao "MESSAGEBOX(msg,16,'Erro') -> MsgErro(msg)"
                $Linhas[$i] = $novaLinha
            }
        }
        # Substituir MESSAGEBOX aviso (icone 48+32)
        elseif ($linha -match '(?i)^\s*MESSAGEBOX\((.+?),\s*48\s*\+\s*32\s*,\s*""\s*\)\s*$') {
            $msg = $Matches[1]
            $novaLinha = $linha -replace '(?i)MESSAGEBOX\(.+?,\s*48\s*\+\s*32\s*,\s*""\s*\)', "MsgAviso($msg)"
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "MESSAGEBOX_TO_MSG" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao "MESSAGEBOX(msg,48+32) -> MsgAviso(msg)"
                $Linhas[$i] = $novaLinha
            }
        }
    }

    return $Linhas
}

#------------------------------------------------------------------------------
# Pattern: Check1.ControlSource em Grid Column (Error 1767)
# Remove linhas Check1.ControlSource que conflitam com Column.ControlSource
#------------------------------------------------------------------------------
function Corrigir-Check1ControlSource {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Remove Check1.ControlSource (conflita com Column.ControlSource)
        if ($linha -match '^\s*\S*\.Check1\.ControlSource\s*=') {
            Add-Correcao -Tipo "CHECK1_CONTROLSOURCE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "Check1.ControlSource conflita com Column.ControlSource (Error 1767)"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# #40 - AddObject com objeto ao inves de strings (sintaxe invertida)
# Detecta: parent.AddObject(loc_oXxx, "nome") -> parent.AddObject("nome", "Classe")
# NOTA: Correcao complexa - apenas DETECTA e reporta, nao corrige automaticamente
#------------------------------------------------------------------------------
function Corrigir-AddObjectInvertido {
    param([string[]]$Linhas)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta AddObject(loc_oXxx, "nome") - objeto como 1o parametro
        if ($linha -match '\.AddObject\s*\(\s*loc_o\w+\s*,\s*"') {
            Add-Correcao -Tipo "ADDOBJECT_INVERTIDO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(MANUAL: trocar para AddObject('nome', 'Classe'))" -Descricao "AddObject recebe (cNome, cClasse) strings, NAO objeto. Causa 'Function argument invalid'"
        }
    }

    return $Linhas
}

#------------------------------------------------------------------------------
# #41 - Grid Column CurrentControl="Check1" sem AddObject previo
# Detecta .CurrentControl = "Check1" sem .AddObject("Check1"...) antes
# Corrige adicionando AddObject + Caption antes do CurrentControl
#------------------------------------------------------------------------------
function Corrigir-GridCheck1SemAddObject {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta .ColumnN.CurrentControl = "Check1" (ou .CurrentControl = "Check1" dentro de WITH)
        if ($linha -match '\.CurrentControl\s*=\s*"Check1"') {
            # Verificar se as 30 linhas anteriores ja tem AddObject("Check1")
            # Lookback ampliado para detectar AddObject dentro de WITH blocks
            $jaTemAddObject = $false
            $lookback = [Math]::Min(30, $i)
            for ($j = $i - $lookback; $j -lt $i; $j++) {
                if ($j -ge 0 -and $Linhas[$j] -match 'AddObject\s*\(\s*[''"]Check1[''"]') {
                    $jaTemAddObject = $true
                    break
                }
            }

            if (-not $jaTemAddObject) {
                # Extrair o prefixo de indentacao e o path do Column
                $indent = ""
                if ($linha -match '^(\s+)') { $indent = $matches[1] }

                # Extrair path do Column (ex: .Column1 ou loc_oP1.grd_4c_X.Column1)
                $colPath = ""
                if ($linha -match '(\S+\.Column\d+)\.CurrentControl') {
                    $colPath = $matches[1]
                } elseif ($linha -match '^\s+\.CurrentControl') {
                    # Dentro de WITH - usar .Column1 baseado no contexto
                    # Buscar para tras pelo WITH mais proximo
                    for ($j = $i - 1; $j -ge [Math]::Max(0, $i - 20); $j--) {
                        if ($Linhas[$j] -match '\.Column(\d+)\.' -or $Linhas[$j] -match 'Column(\d+)\.Sparse') {
                            $colPath = ".Column$($matches[1])"
                            break
                        }
                    }
                }

                if ($colPath) {
                    $resultado += "${indent}${colPath}.AddObject(`"Check1`", `"CheckBox`")"
                    $resultado += "${indent}${colPath}.Check1.Caption = `"`""
                } else {
                    # Fallback: adicionar com .Column1 generico
                    $resultado += "${indent}.AddObject(`"Check1`", `"CheckBox`")"
                    $resultado += "${indent}.Check1.Caption = `"`""
                }

                Add-Correcao -Tipo "GRID_CHECK1_SEM_ADDOBJECT" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "Adicionado AddObject('Check1','CheckBox') + Check1.Caption antes" -Descricao "CurrentControl='Check1' requer AddObject previo (Unknown member CHECK1 cascateia)"
            }
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# #50 - PageFrame Visible ausente (objetos AddObject iniciam Visible=.F.)
# Detecta pgf_4c_Paginas.ActivePage = 1 sem pgf_4c_Paginas.Visible = .T. antes
# Adiciona .Visible = .T. antes do ActivePage
#------------------------------------------------------------------------------
function Corrigir-PageFrameVisibleAusente {
    param([string[]]$Linhas)

    $resultado = @()
    $temPageFrame = ($Linhas -join "`n") -match 'pgf_4c_Paginas'
    $temVisible = ($Linhas -join "`n") -match 'pgf_4c_Paginas\.Visible\s*=\s*\.T\.'

    if ($temPageFrame -and -not $temVisible) {
        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            $linha = $Linhas[$i]
            if ($linha -match '^\s*(THIS\.)?pgf_4c_Paginas\.ActivePage\s*=\s*1') {
                $indent = ""
                if ($linha -match '^(\s+)') { $indent = $matches[1] }
                $resultado += "${indent}THIS.pgf_4c_Paginas.Visible = .T."
                Add-Correcao -Tipo "PAGEFRAME_VISIBLE_AUSENTE" -Linha ($i + 1) -Original "(ausente)" -Corrigido "pgf_4c_Paginas.Visible = .T." -Descricao "AddObject cria controles com Visible=.F. - PageFrame precisa ser tornado visivel"
            }
            $resultado += $linha
        }
    } else {
        $resultado = $Linhas
    }

    return $resultado
}

#------------------------------------------------------------------------------
# #49 - Page.Visible (Page NAO tem propriedade Visible em VFP9)
# Detecta .PageN.Visible = .T./.F. e remove a linha
# Pages sao controladas pelo PageFrame via ActivePage, nao tem Visible
#------------------------------------------------------------------------------
function Corrigir-PageVisible {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '\.Page\d+\.Visible\s*=') {
            Add-Correcao -Tipo "PAGE_VISIBLE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(linha removida)" -Descricao "Page NAO tem propriedade Visible em VFP9 - causa 'Property VISIBLE is not found'"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# #45 - IF cond THEN cmd (inline IF com THEN)
# VFP9 NAO suporta THEN keyword em IF. Gera "Command contains unrecognized phrase/keyword."
# Fix: expandir para multi-linha IF / ENDIF
#------------------------------------------------------------------------------
function Corrigir-InlineIfThen {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta: IF <cond> THEN <cmd>  (THEN seguido de algo na mesma linha, fora de comentarios)
        # Nao processar linhas que sao comentarios (*  ou &&)
        $linhaT = $linha.TrimStart()
        if ($linhaT -notmatch '^[*&]' -and $linha -match '^(\s*)IF\s+(.+?)\s+THEN\s+(.+)$') {
            $indent = $Matches[1]
            $cond   = $Matches[2].Trim()
            $cmd    = $Matches[3].Trim()

            $resultado += "${indent}IF ${cond}"
            $resultado += "${indent}    ${cmd}"
            $resultado += "${indent}ENDIF"

            Add-Correcao -Tipo "INLINE_IF_THEN" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "IF ${cond} / ${cmd} / ENDIF" -Descricao "VFP9 nao suporta THEN em IF - expandido para multi-linha"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# #46 - COUNT TO var IN alias
# VFP9 COUNT nao tem clausula IN. Gera "Command contains unrecognized phrase/keyword."
# Fix: SELECT alias + COUNT TO var
#------------------------------------------------------------------------------
function Corrigir-CountToIn {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta: COUNT TO var IN alias  (com ou sem condicao FOR)
        if ($linha -match '^(\s*)COUNT\s+TO\s+(\w+)\s+IN\s+(\S+)(.*)$') {
            $indent    = $Matches[1]
            $var       = $Matches[2]
            $alias     = $Matches[3]
            $resto     = $Matches[4].Trim()   # pode ser FOR condicao ou vazio

            $resultado += "${indent}SELECT ${alias}"
            if ($resto) {
                $resultado += "${indent}COUNT TO ${var} ${resto}"
            } else {
                $resultado += "${indent}COUNT TO ${var}"
            }

            Add-Correcao -Tipo "COUNT_TO_IN" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "SELECT ${alias} + COUNT TO ${var}" -Descricao "VFP9 COUNT nao tem clausula IN - convertido para SELECT + COUNT TO"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# #47 - CheckBox .Value com tipo logico (.T./.F.) ao inves de numerico (0/1)
# CheckBox.Value DEVE ser NUMERICO para evitar type mismatch em comparacoes
# Fix: chk_4c_*.Value = .T. -> 1, chk_4c_*.Value = .F. -> 0
#------------------------------------------------------------------------------
function Corrigir-CheckBoxValueLogico {
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta chk_4c_*.Value = .T. e troca por 1
        if ($linha -match '(chk_4c_\w+\.Value\s*=\s*)\.T\.') {
            $linhaCorrigida = $linha -replace '(chk_4c_\w+\.Value\s*=\s*)\.T\.', '${1}1'
            Add-Correcao -Tipo "CHECKBOX_VALUE_LOGICO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $linhaCorrigida.Trim() -Descricao "CheckBox.Value deve ser numerico, .T. trocado por 1"
            $resultado += $linhaCorrigida
            continue
        }

        # Detecta chk_4c_*.Value = .F. e troca por 0
        if ($linha -match '(chk_4c_\w+\.Value\s*=\s*)\.F\.') {
            $linhaCorrigida = $linha -replace '(chk_4c_\w+\.Value\s*=\s*)\.F\.', '${1}0'
            Add-Correcao -Tipo "CHECKBOX_VALUE_LOGICO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $linhaCorrigida.Trim() -Descricao "CheckBox.Value deve ser numerico, .F. trocado por 0"
            $resultado += $linhaCorrigida
            continue
        }

        # Detecta .Value = .T. dentro de WITH block para CheckBox (sem prefixo chk_4c_)
        # Apenas se a linha anterior ou contexto sugere CheckBox
        # Nao implementado - risco de falso positivo

        $resultado += $linha
    }

    return $resultado
}

#------------------------------------------------------------------------------
# FunÃ§Ã£o principal
#------------------------------------------------------------------------------

#------------------------------------------------------------------------------
# #48 - CREATEOBJECT("XxxBO") verifica se DEFINE CLASS existe no arquivo .prg
# Se o nome usado no CREATEOBJECT nao corresponde ao DEFINE CLASS real,
# corrige automaticamente (ex: carBO -> CargoBO)
#------------------------------------------------------------------------------
# =============================================================================
# #51 FormatarGridLista ausente - metodo chamado mas nao definido
# =============================================================================
function Corrigir-FormatarGridListaAusente {
    param([string[]]$Linhas)

    $conteudo = $Linhas -join "`n"
    # Se chama FormatarGridLista mas nao define o PROCEDURE
    $chamado = $conteudo -match '(?i)THIS\.FormatarGridLista\s*\('
    $definido = $conteudo -match '(?i)PROCEDURE\s+FormatarGridLista\b'

    if ($chamado -and -not $definido) {
        # Inserir o metodo padrao antes de ENDDEFINE
        $resultado = @()
        $inserido = $false
        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            if (-not $inserido -and $Linhas[$i] -match '^\s*ENDDEFINE\s*$') {
                $resultado += ""
                $resultado += "    *--------------------------------------------------------------------------"
                $resultado += "    * FormatarGridLista - Formata visual do grid da lista"
                $resultado += "    *--------------------------------------------------------------------------"
                $resultado += "    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)"
                $resultado += "        WITH par_oGrid"
                $resultado += "            IF .ColumnCount > 0"
                $resultado += '                .FontName = "Tahoma"'
                $resultado += "                .FontSize = 8"
                $resultado += "            ENDIF"
                $resultado += "        ENDWITH"
                $resultado += "    ENDPROC"
                $resultado += ""
                $inserido = $true
                Add-Correcao -Tipo "FORMATAR_GRID_LISTA_AUSENTE" -Linha ($i + 1) -Original "(metodo ausente)" -Corrigido "PROCEDURE FormatarGridLista adicionado" -Descricao "Metodo chamado mas nao definido - padrao Tahoma 8pt"
            }
            $resultado += $Linhas[$i]
        }
        return $resultado
    }
    return $Linhas
}

# =============================================================================
# #52 Property declaration + AddObject mesmo nome = "Object name is invalid"
# =============================================================================
function Corrigir-PropertyAddObjectConflito {
    param([string[]]$Linhas)

    $resultado = @()
    # Coletar nomes de AddObject
    $addObjNames = @()
    foreach ($l in $Linhas) {
        if ($l -match '(?i)THIS\.AddObject\s*\(\s*"(\w+)"') {
            $addObjNames += $Matches[1].ToLower()
        }
    }

    if ($addObjNames.Count -eq 0) { return $Linhas }

    $dentroDefineClass = $false
    $primeiroProc = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*DEFINE\s+CLASS\b') { $dentroDefineClass = $true }
        if ($linha -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\b') { $primeiroProc = $true }

        # Propriedades estao entre DEFINE CLASS e primeiro PROCEDURE
        if ($dentroDefineClass -and -not $primeiroProc) {
            # Detecta: nome_objeto = .NULL. ou nome_objeto = ""
            if ($linha -match '(?i)^\s+(\w+)\s*=\s*(\.NULL\.|""|\.F\.|0)\s*$') {
                $propName = $Matches[1].ToLower()
                if ($addObjNames -contains $propName) {
                    Add-Correcao -Tipo "PROPERTY_ADDOBJECT_CONFLITO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "Propriedade '$propName' conflita com AddObject mesmo nome - 'Object name is invalid'"
                    continue  # Remove a linha
                }
            }
        }
        $resultado += $linha
    }
    return $resultado
}

# =============================================================================
# #53 AddObject com nome duplicado no mesmo container/metodo
# =============================================================================
function Corrigir-AddObjectDuplicado {
    param([string[]]$Linhas)

    $resultado = @()
    $addObjPorMetodo = @{}  # key=metodo, value=hash de parent.name
    $metodoAtual = ""

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Rastrear metodo atual
        if ($linha -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+(\w+)') {
            $metodoAtual = $Matches[2].ToLower()
            $addObjPorMetodo[$metodoAtual] = @{}
        }

        # Detectar AddObject
        if ($metodoAtual -and $linha -match '(?i)(\w+)\.AddObject\s*\(\s*"(\w+)"\s*,\s*"(\w+)"') {
            $parent = $Matches[1].ToLower()
            $objName = $Matches[2].ToLower()
            $objClass = $Matches[3]
            $key = "${parent}.${objName}"

            if (-not $addObjPorMetodo.ContainsKey($metodoAtual)) {
                $addObjPorMetodo[$metodoAtual] = @{}
            }

            if ($addObjPorMetodo[$metodoAtual].ContainsKey($key)) {
                # Nome duplicado! Renomear com sufixo numerico
                $counter = 2
                $newName = "${objName}${counter}"
                while ($addObjPorMetodo[$metodoAtual].ContainsKey("${parent}.${newName}")) {
                    $counter++
                    $newName = "${objName}${counter}"
                }
                $oldObjName = $Matches[2]  # Case original
                $novaLinha = $linha -replace "(?i)AddObject\s*\(\s*`"$oldObjName`"", "AddObject(`"${newName}`""
                Add-Correcao -Tipo "ADDOBJECT_DUPLICADO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $novaLinha.Trim() -Descricao "Nome duplicado '$objName' no mesmo container - renomeado para '$newName'"
                $addObjPorMetodo[$metodoAtual]["${parent}.${newName}"] = $true

                # Tambem renomear referencias subsequentes neste metodo (proximo WITH block)
                $resultado += $novaLinha
                # Renomear no WITH que segue
                $j = $i + 1
                while ($j -lt $Linhas.Count -and $Linhas[$j] -notmatch '(?i)^\s*ENDWITH') {
                    $Linhas[$j] = $Linhas[$j] -replace "(?i)\b$oldObjName\b", $newName
                    $j++
                }
                if ($j -lt $Linhas.Count) {
                    # ENDWITH line - no change needed
                }
                continue
            } else {
                $addObjPorMetodo[$metodoAtual][$key] = $true
            }
        }
        $resultado += $linha
    }
    return $resultado
}

# =============================================================================
# #54 Container AddObject sem .Visible = .T. -> botoes/controles ficam invisiveis
# =============================================================================
function Corrigir-ContainerVisibleAusente {
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]@()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        [void]$resultado.Add($Linhas[$i])

        # Detectar ENDWITH apos bloco de Container (cnt_4c_*)
        if ($Linhas[$i] -match '^\s*ENDWITH\s*$' -and $i -ge 2) {
            # Verificar se o WITH anterior era para um container cnt_4c_*
            $temVisibleTrue = $false
            $temVisibleFalse = $false
            $ehContainer = $false
            $ehPage = $false
            $containerName = ""
            for ($j = $i - 1; $j -ge [Math]::Max(0, $i - 30); $j--) {
                if ($Linhas[$j] -match '(?i)WITH\s+.*\.(cnt_4c_\w+)\s*$') {
                    $containerName = $Matches[1]
                    # Erro501 (sweep 2026-10-06): so o bloco de CONFIGURACAO logo apos o
                    # AddObject conta - eh ali que o container nasce invisivel. Antes qualquer
                    # WITH do container sem .Visible ganhava .Visible = .T., inclusive em metodo
                    # de RUNTIME: no FormSigPrGlp o LimparCampos passou a reabrir os paineis
                    # Container2/Container5 que o RestaurarGradePrincipal tinha fechado.
                    $k = $j - 1
                    while ($k -ge 0 -and ($Linhas[$k] -match '^\s*$' -or $Linhas[$k] -match '^\s*(\*|&&)')) { $k-- }
                    $ehContainer = ($k -ge 0 -and $Linhas[$k] -match ('(?i)AddObject\s*\(\s*"' + [regex]::Escape($containerName) + '"\s*,\s*"Container"'))
                    break
                }
                # Detectar se eh WITH para Page (Page1, Page2, etc) - Pages NAO tem Visible
                if ($Linhas[$j] -match '(?i)WITH\s+.*\.Page\d+\s*$') {
                    $ehPage = $true
                    break
                }
                if ($Linhas[$j] -match '(?i)\.Visible\s*=\s*\.T\.') {
                    $temVisibleTrue = $true
                }
                if ($Linhas[$j] -match '(?i)\.Visible\s*=\s*\.F\.') {
                    $temVisibleFalse = $true
                }
                if ($Linhas[$j] -match '(?i)WITH\s+') { break }  # Outro WITH
            }
            # Adicionar .Visible = .T. SOMENTE se:
            # 1. Eh container cnt_4c_* (nao Page)
            # 2. NAO tem .Visible = .T. (ja definido)
            # 3. NAO tem .Visible = .F. (container flutuante intencional)
            if ($ehContainer -and -not $ehPage -and -not $temVisibleTrue -and -not $temVisibleFalse) {
                $indentacao = if ($Linhas[$i] -match '^(\s*)') { $Matches[1] + "    " } else { "            " }
                $resultado.RemoveAt($resultado.Count - 1)  # Remove ENDWITH
                [void]$resultado.Add("${indentacao}.Visible     = .T.")
                [void]$resultado.Add($Linhas[$i])  # Re-adiciona ENDWITH
                Add-Correcao -Tipo "CONTAINER_VISIBLE_AUSENTE" -Linha ($i + 1) -Original "(ausente)" -Corrigido ".Visible = .T." -Descricao "Container '$containerName' sem Visible = .T. - controles ficam invisiveis"
            }
        }
    }
    return $resultado
}

# =============================================================================
# #55 LPARAMETERS duplicado apos PROCEDURE com parametros na assinatura
# =============================================================================
function Corrigir-LparametersNoProcedure {
    param([string[]]$Linhas)

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Detectar PROCEDURE com parametros na assinatura
        if ($Linhas[$i] -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+\w+\s*\(par_\w+') {
            $resultado += $Linhas[$i]
            # Verificar se proxima linha eh LPARAMETERS
            if ($i + 1 -lt $Linhas.Count -and $Linhas[$i + 1] -match '(?i)^\s*LPARAMETERS\s+') {
                Add-Correcao -Tipo "LPARAMETERS_DUPLICADO" -Linha ($i + 2) -Original $Linhas[$i + 1].Trim() -Corrigido "(removido)" -Descricao "LPARAMETERS duplicado - parametros ja declarados no PROCEDURE. Causa 'Unrecognized command verb'."
                $i++  # Skip a linha LPARAMETERS
            }
        } else {
            $resultado += $Linhas[$i]
        }
    }
    return $resultado
}

function Corrigir-CreateObjectVsDefineClass {
    param([string[]]$Linhas, [string]$TaskDir)

    $classesDir = Join-Path (Get-RaizRepo4c) "projeto\app\classes"
    if (-not (Test-Path $classesDir)) { return $Linhas }

    # Carrega todos os BO files e seus DEFINE CLASS names
    $boMap = @{}
    $boFiles = Get-ChildItem -Path $classesDir -Filter "*BO.prg" -ErrorAction SilentlyContinue
    foreach ($bf in $boFiles) {
        $boContent = Get-Content $bf.FullName -Raw -ErrorAction SilentlyContinue
        if ($boContent -match "(?i)DEFINE\s+CLASS\s+(\w+BO)\s+AS") {
            $boMap[$Matches[1].ToLower()] = @{
                RealName = $Matches[1]
                BaseName = $bf.BaseName
                Prefix = ($Matches[1] -replace '(?i)BO$','').ToLower()
            }
        }
    }
    if ($boMap.Count -eq 0) { return $Linhas }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*\*') { continue }

        if ($linha -match 'CREATEOBJECT\s*\(\s*"([^"]+BO)"\s*\)') {
            $boNameUsado = $Matches[1]

            # Se ja existe exatamente, pula
            if ($boMap.ContainsKey($boNameUsado.ToLower())) { continue }

            # Busca BO com prefixo compativel
            $prefUsado = ($boNameUsado -replace '(?i)BO$','').ToLower()
            foreach ($entry in $boMap.Values) {
                if ($entry.Prefix.Contains($prefUsado) -or $prefUsado.Contains($entry.Prefix)) {
                    $Linhas[$i] = $linha -replace [regex]::Escape("CREATEOBJECT(`"$boNameUsado`")"), "CREATEOBJECT(`"$($entry.RealName)`")"
                    Add-Correcao -Tipo "CREATEOBJECT_VS_DEFINECLASS" -Linha ($i + 1) `
                        -Original "CREATEOBJECT(`"$boNameUsado`")" `
                        -Corrigido "CREATEOBJECT(`"$($entry.RealName)`")" `
                        -Descricao "Nome BO corrigido: arquivo tem DEFINE CLASS $($entry.RealName)"
                    break
                }
            }
        }
    }
    return $Linhas
}

# =============================================================================
# #56 Container.Themes = .F. -> Container nao tem Themes em VFP9
# =============================================================================
# -----------------------------------------------------------------------------
# Helpers de ESCOPO DE WITH (Erro501, sweep 2026-10-06)
# Os patterns de "propriedade que Container nao tem" decidiam pelo WITH EXTERNO:
# ContainerThemes ligava em qualquer WITH ...cnt_4c_X e so desligava no 1o ENDWITH;
# ContainerBorderStyle ficava ligado por TODOS os WITH aninhados apos um AddObject
# de Container. No FormProduto removeram .BorderStyle de um OptionGroup e .Themes de
# um TextBox - ambos TEM essas propriedades (automation\propriedades_baseclasses.txt).
# O certo eh olhar o alvo do WITH MAIS INTERNO e a classe com que ele foi criado.
# -----------------------------------------------------------------------------
function Get-ClassePorNomeAddObject {
    # nome (minusculo) -> classe (minuscula); nome reaproveitado com classes diferentes
    # vira '<<ambiguo>>' e nao eh mutado (mesmo cuidado da regra #33).
    param([string[]]$Linhas)
    $mapa = @{}
    foreach ($l in $Linhas) {
        foreach ($m in [regex]::Matches($l, '(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"(\w+)"')) {
            $nome = $m.Groups[1].Value.ToLower(); $cls = $m.Groups[2].Value.ToLower()
            if ($mapa.ContainsKey($nome) -and $mapa[$nome] -ne $cls) { $mapa[$nome] = '<<ambiguo>>' }
            else { $mapa[$nome] = $cls }
        }
    }
    return $mapa
}
function Get-AlvoDoWith {
    # "WITH loc_oPg.cnt_4c_X.opt_4c_Y" -> "opt_4c_y"; WITH de variavel/THIS -> "" (desconhecido)
    param([string]$Linha)
    $m = [regex]::Match($Linha, '(?i)^\s*WITH\s+(.+?)\s*(&&.*)?$')
    if (-not $m.Success) { return $null }
    $expr = $m.Groups[1].Value
    if ($expr -notmatch '\.') { return "" }
    return ($expr -split '\.')[-1].Trim().ToLower()
}

function Corrigir-ContainerThemes {
    param([string[]]$Linhas)

    $resultado = @()
    $classes = Get-ClassePorNomeAddObject -Linhas $Linhas
    $pilha = New-Object System.Collections.Stack

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $alvo = Get-AlvoDoWith -Linha $Linhas[$i]
        if ($null -ne $alvo) { $pilha.Push($alvo) }
        elseif ($Linhas[$i] -match '(?i)^\s*ENDWITH\b' -and $pilha.Count -gt 0) { [void]$pilha.Pop() }
        # So remove se o WITH MAIS INTERNO aponta para objeto criado como Container
        $dentroWithContainer = ($pilha.Count -gt 0 -and $classes[$pilha.Peek()] -eq 'container')
        if ($dentroWithContainer -and $Linhas[$i] -match '(?i)^\s*\.Themes\s*=') {
            Add-Correcao -Tipo "CONTAINER_THEMES" -Linha ($i + 1) -Original $Linhas[$i].Trim() -Corrigido "(removido)" -Descricao "Container nao tem .Themes em VFP9 - propriedade inexistente"
            continue
        }
        $resultado += $Linhas[$i]
    }
    return $resultado
}

# =============================================================================
# #57 MsgConfirma() = 6 -> MsgConfirma retorna logical, nao numerico
# =============================================================================
function Corrigir-MsgConfirmaNumerico {
    param([string[]]$Linhas)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Detectar IF var = 6 onde var veio de MsgConfirma
        if ($Linhas[$i] -match '(?i)^\s*IF\s+(\w+)\s*=\s*6\s*$') {
            $varName = $Matches[1]
            # Verificar se a variavel foi atribuida de MsgConfirma nas 5 linhas anteriores
            for ($j = [Math]::Max(0, $i - 5); $j -lt $i; $j++) {
                if ($Linhas[$j] -match "(?i)$varName\s*=\s*MsgConfirma\(") {
                    $original = $Linhas[$i]
                    $Linhas[$i] = $Linhas[$i] -replace '(?i)(IF\s+\w+)\s*=\s*6\s*$', '$1'
                    Add-Correcao -Tipo "MSGCONFIRMA_NUMERICO" -Linha ($i + 1) -Original $original.Trim() -Corrigido $Linhas[$i].Trim() -Descricao "MsgConfirma retorna .T./.F., nao numerico 6"
                    break
                }
            }
        }
    }
    return $Linhas
}

function Corrigir-AppendFromSemSelect {
    <#
    .SYNOPSIS
    Detecta ZAP IN cursor seguido de APPEND FROM sem SELECT cursor antes.
    ZAP IN nao muda a work area corrente, entao APPEND FROM vai para o cursor errado.
    Fix: adiciona SELECT cursor_destino antes do APPEND FROM.
    #>
    param([string[]]$Linhas)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Detecta: ZAP IN cursor_xxx
        if ($Linhas[$i] -match '(?i)^\s*ZAP\s+IN\s+(\w+)\s*$') {
            $cursorDestino = $Matches[1]
            # Verifica as proximas 3 linhas por APPEND FROM sem SELECT antes
            for ($j = $i + 1; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                # Se encontrou SELECT cursor_destino antes, OK
                if ($Linhas[$j] -match "(?i)^\s*SELECT\s+$([regex]::Escape($cursorDestino))\s*$") {
                    break
                }
                # Se encontrou APPEND FROM sem SELECT antes
                if ($Linhas[$j] -match '(?i)^\s*APPEND\s+FROM\s+') {
                    $indent = $Linhas[$j] -replace '^(\s*).*', '$1'
                    $selectLine = "${indent}SELECT $cursorDestino"
                    # Tambem corrigir ZAP IN -> SELECT + ZAP (sem IN)
                    $originalZap = $Linhas[$i]
                    $zapIndent = $Linhas[$i] -replace '^(\s*).*', '$1'
                    $Linhas[$i] = "${zapIndent}SELECT $cursorDestino"
                    # Inserir ZAP na linha seguinte
                    $zapLine = "${zapIndent}ZAP"
                    $novasLinhas = [System.Collections.ArrayList]@($Linhas[0..$i])
                    [void]$novasLinhas.Add($zapLine)
                    if ($i + 1 -lt $Linhas.Count) {
                        $novasLinhas.AddRange($Linhas[($i + 1)..($Linhas.Count - 1)])
                    }
                    $Linhas = $novasLinhas.ToArray()
                    Add-Correcao -Tipo "APPEND_FROM_SEM_SELECT" -Linha ($i + 1) -Original $originalZap.Trim() -Corrigido "SELECT $cursorDestino + ZAP" -Descricao "ZAP IN nao muda work area - SELECT cursor antes de APPEND FROM"
                    break
                }
            }
        }
    }
    return $Linhas
}

function Corrigir-GridRecordMarkDeleteMark {
    <#
    .SYNOPSIS
    Detecta grids criados via AddObject sem RecordMark=.F. e DeleteMark=.F.
    Adiciona as propriedades dentro do bloco WITH do grid.

    SAFETY GUARD (2026-07-02): Grids configurados via helper (ex:
    ConfigurarGrdP1) NAO tem WITH direto apos AddObject. Sem esse guard,
    o pattern encontrava o ENDWITH do CommandButton adjacente (padrao
    classico: cmd_4c_SelXxx logo abaixo do grid) e injetava .RecordMark
    dentro de WITH de CommandButton, causando "Property RECORDMARK is not
    found" em runtime - engolido silenciosamente por CATCH em
    InicializarForm, resultando em "VARTYPE retornou: L" no menu (Erro17
    Formsigrepes.prg 2026-07-02). Agora exige `WITH <gridName>` explicito
    entre o AddObject e o ENDWITH.

    PROFUNDIDADE DE WITH (Erro191-FormLpr, 2026-10-07): a versao anterior
    injetava antes do PRIMEIRO ENDWITH apos o WITH do grid - que, quando o
    grid tem `WITH .Column1 ... ENDWITH` aninhado, eh o ENDWITH da COLUNA.
    O pattern pos `.RecordMark = .F.` dentro de `WITH .Column1` no FormLpr
    (grd_4c_Grade). Column nao tem RecordMark: o erro abortava o
    ConfigurarPaginaDados ali e NADA abaixo era criado - botoes Inserir/
    Excluir/Copiar, 4 OptionGroups, container de Compra e todos os BINDEVENTs
    da pagina. A grade vizinha (grd_4c_GradeC) escapou so porque ja declarava
    RecordMark. Agora: (1) acha o ENDWITH que FECHA o WITH do grid contando a
    profundidade; (2) so considera RecordMark/DeleteMark declarados no nivel
    do grid (depth 0) ou qualificados pelo nome do grid; (3) janela ate 400
    linhas, sem atravessar PROCEDURE/ENDPROC; (4) REPARA: RecordMark/
    DeleteMark cujo WITH mais interno eh Column/Header/Text/controle eh
    removido (a injecao da mesma passada recoloca no nivel do grid).
    Calibracao: no projeto o reparo so tem 1 alvo historico (FormLpr HEAD,
    linha 1194), ja corrigido a mao.
    #>
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # --- (4) REPARO: RecordMark/DeleteMark dentro de WITH que nao eh grid ---
    $pilha = New-Object System.Collections.Stack
    $remover = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $x = $Linhas[$i]
        if ($x -match '^\s*(\*|&&)') { continue }
        if ($x -match '(?i)^\s*(PROCEDURE|FUNCTION|ENDPROC|ENDFUNC)\b') { $pilha.Clear(); continue }
        if ($x -match '(?i)^\s*WITH\s+(.+?)\s*$') { $pilha.Push($Matches[1]); continue }
        if ($x -match '(?i)^\s*ENDWITH\b') { if ($pilha.Count -gt 0) { [void]$pilha.Pop() }; continue }
        if ($x -match '(?i)^\s*\.(RecordMark|DeleteMark)\s*=' -and $pilha.Count -gt 0) {
            $alvo = [string]$pilha.Peek()
            if ($alvo -match '(?i)(^|\.)(Column\d+|Columns\(.+\)|Header\d+|Text\d+|(txt|cmd|lbl|cnt|opt|chk|obj|cbo|lst|edt|img|shp)_4c_\w+)\s*$') {
                $remover += $i
                Add-Correcao -Tipo "GRID_RECORDMARK_EM_COLUNA" -Linha ($i + 1) -Original $x.Trim() -Corrigido "(removido - RecordMark/DeleteMark so existem no Grid)" -Descricao ("Pattern GridRecordMarkDeleteMark (reparo): .RecordMark/.DeleteMark dentro de WITH $alvo. Column/Header/controle nao tem a propriedade: " + "'Property RECORDMARK is not found' abortava o metodo de configuracao ali e tudo abaixo deixava de ser criado. Origem: Erro191-FormLpr.")
            }
        }
    }
    if ($remover.Count -gt 0) {
        $Linhas = @(for ($k = 0; $k -lt $Linhas.Count; $k++) { if ($remover -notcontains $k) { $Linhas[$k] } })
    }

    # --- injecao no nivel do grid ---
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Detecta: AddObject("grd_4c_...", "Grid")
        if ($Linhas[$i] -notmatch '(?i)AddObject\(\s*"(grd_4c_\w+)"\s*,\s*"Grid"\s*\)') { continue }
        $gridName = $Matches[1]
        $limite = [Math]::Min($i + 400, $Linhas.Count)

        # SAFETY GUARD: WITH explicito do proprio grid, antes do fim do metodo
        $withIdx = -1
        for ($j = $i + 1; $j -lt $limite; $j++) {
            if ($Linhas[$j] -match '(?i)^\s*(PROCEDURE|FUNCTION|ENDPROC|ENDFUNC)\b') { break }
            if ($Linhas[$j] -match "(?i)^\s*WITH\s+.*\b$([regex]::Escape($gridName))\s*$") { $withIdx = $j; break }
        }
        if ($withIdx -lt 0) { continue }

        # ENDWITH que FECHA o WITH do grid (pula os aninhados) + props no nivel do grid
        $temRecordMark = $false
        $temDeleteMark = $false
        $endWithIdx = -1
        $prof = 0
        for ($j = $withIdx + 1; $j -lt $limite; $j++) {
            $x = $Linhas[$j]
            if ($x -match '(?i)^\s*(PROCEDURE|FUNCTION|ENDPROC|ENDFUNC)\b') { break }
            if ($x -match '^\s*(\*|&&)') { continue }
            if ($x -match '(?i)^\s*WITH\s+') { $prof++; continue }
            if ($x -match '(?i)^\s*ENDWITH\b') {
                if ($prof -eq 0) { $endWithIdx = $j; break }
                $prof--
                continue
            }
            if ($prof -eq 0) {
                if ($x -match '(?i)^\s*\.RecordMark\s*=') { $temRecordMark = $true }
                if ($x -match '(?i)^\s*\.DeleteMark\s*=') { $temDeleteMark = $true }
            }
        }
        if ($endWithIdx -lt 0) { continue }

        # forma qualificada em qualquer ponto do metodo (loc_oGrid.RecordMark / <...>.grd_4c_X.RecordMark)
        $fimMetodo = $endWithIdx
        while ($fimMetodo -lt $Linhas.Count - 1 -and $Linhas[$fimMetodo] -notmatch '(?i)^\s*(ENDPROC|ENDFUNC)\b') { $fimMetodo++ }
        for ($j = $i; $j -le $fimMetodo; $j++) {
            if ($Linhas[$j] -match "(?i)(\b$([regex]::Escape($gridName))|\bloc_oGrid\w*)\.RecordMark\s*=") { $temRecordMark = $true }
            if ($Linhas[$j] -match "(?i)(\b$([regex]::Escape($gridName))|\bloc_oGrid\w*)\.DeleteMark\s*=") { $temDeleteMark = $true }
        }
        # Semantica da versao anterior PRESERVADA: so injeta quando falta
        # RecordMark (DeleteMark vai junto, nunca sozinho). Injetar DeleteMark
        # sozinho mutaria grids que o pattern nunca tocou (medido: FormSigPdM10
        # grd_4c_MatGeral) - ampliar alcance exige conferir o legado (regra #44).
        if ($temRecordMark) { continue }

        $indent = $Linhas[$endWithIdx] -replace '^(\s*).*', '$1'
        $propIndent = $indent + "    "
        $novas = [System.Collections.ArrayList]@()
        for ($k = 0; $k -lt $Linhas.Count; $k++) {
            if ($k -eq $endWithIdx) {
                if (!$temRecordMark) { [void]$novas.Add("${propIndent}.RecordMark   = .F.") }
                if (!$temDeleteMark) { [void]$novas.Add("${propIndent}.DeleteMark   = .F.") }
                Add-Correcao -Tipo "GRID_RECORDMARK_DELETEMARK" -Linha ($k + 1) -Original "(ausente)" -Corrigido ".RecordMark = .F. + .DeleteMark = .F." -Descricao "Grid $gridName sem RecordMark/DeleteMark - barras de marcacao visiveis"
            }
            [void]$novas.Add($Linhas[$k])
        }
        $Linhas = $novas.ToArray()
    }
    return $Linhas
}

# =============================================================================
# #59/#60 BackStyle em CommandGroup, OptionGroup, CommandButton -> remover
# BackStyle NAO existe nesses controles em VFP9.
# Apenas Label, CheckBox, Shape, Container, Image possuem BackStyle.
# =============================================================================
function Corrigir-BackStyleInexistente {
    <#
    .SYNOPSIS
    Remove .BackStyle de CommandButton (standalone ou .Buttons(N) de CommandGroup).
    CommandButton NAO possui BackStyle em VFP9.
    EXCECOES:
      - CommandGroup TEM BackStyle (descoberto via framework btnReport, 2026-05-15).
        Inicialmente esta funcao tambem removia de CommandGroup, mas isso quebrava
        forms REPORT cujo CommandGroup precisa de BackStyle=0 (transparente sobre
        o fundo do form). Agora preservado.
      - OptionButton (.Buttons(N) de OptionGroup) TEM BackStyle - NUNCA remover.
        Pattern #86 injeta BackStyle=0 em OptionGroup.Buttons(N) se ausente.
    #>
    param([string[]]$Linhas)

    # Fase 1: mapear nomes de CommandGroup vs OptionGroup separadamente
    $commandGroupNames = [System.Collections.Generic.HashSet[string]]@()
    $optionGroupNames = [System.Collections.Generic.HashSet[string]]@()
    $buttonNames = [System.Collections.Generic.HashSet[string]]@()
    for ($k = 0; $k -lt $Linhas.Count; $k++) {
        $lk = $Linhas[$k]
        if ($lk -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"CommandGroup"\s*\)') {
            [void]$commandGroupNames.Add($Matches[1])
        }
        elseif ($lk -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"OptionGroup"\s*\)') {
            [void]$optionGroupNames.Add($Matches[1])
        }
        elseif ($lk -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"CommandButton"\s*\)') {
            [void]$buttonNames.Add($Matches[1])
        }
    }

    $resultado = @()
    $insideCommandGroupWith = $false
    $insideOptionGroupButtonsWith = $false
    $insideCommandButtonWith = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $remover = $false

        # Detecta WITH block que referencia um botao (CommandGroup tem BackStyle - nao tracked)
        if ($linha -match '(?i)^\s*WITH\s+') {
            # CommandButton standalone (WITH ref.cmdbutton)
            foreach ($name in $buttonNames) {
                if ($linha -match "(?i)\.$([regex]::Escape($name))\s*$") {
                    $insideCommandButtonWith = $true
                    break
                }
            }
            # Detecta WITH para .Buttons(N) - identificar se grupo pai e CommandGroup ou OptionGroup
            if ($linha -match '(?i)^\s*WITH\s+([a-zA-Z_][\w\.]*)\.Buttons\s*\(\s*\d+\s*\)\s*$') {
                $refCompleta = $Matches[1]
                $nomeGrupo = ($refCompleta -split '\.')[-1]
                if ($optionGroupNames.Contains($nomeGrupo)) {
                    $insideOptionGroupButtonsWith = $true
                }
                else {
                    # Default: tratar como CommandGroup.Buttons(N) -> CommandButton (sem BackStyle)
                    $insideCommandButtonWith = $true
                }
            }
        }

        # Dentro de WITH, remover .BackStyle APENAS em CommandButton (standalone ou Buttons() de CommandGroup).
        # CommandGroup TEM BackStyle - nao remover.
        # OptionButton (Buttons() de OptionGroup) TEM BackStyle - nao remover.
        if ($insideCommandButtonWith -and (-not $insideOptionGroupButtonsWith) -and $linha -match '(?i)^\s*\.BackStyle\s*=') {
            $remover = $true
            $tipoControle = if ($insideCommandGroupWith) { "CommandGroup" } else { "CommandButton" }
            Add-Correcao -Tipo "BACKSTYLE_INEXISTENTE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "$tipoControle nao tem BackStyle em VFP9 (OptionGroup.Buttons preservado por #86)"
        }

        if ($linha -match '(?i)^\s*ENDWITH\b') {
            $insideCommandGroupWith = $false
            $insideOptionGroupButtonsWith = $false
            $insideCommandButtonWith = $false
        }

        if (-not $remover) {
            $resultado += $linha
        }
    }
    return $resultado
}

# =============================================================================
# #86 OptionGroup.Buttons(N) sem BackStyle=0 -> injetar (task022)
# OptionButton TEM BackStyle. Sem BackStyle=0, fundo opaco clipa captions
# acentuadas ("N"+CHR(227)+"o" aparece como "Na").
# =============================================================================
function Corrigir-OptionGroupButtonsBackStyle {
    param([string[]]$Linhas)

    # Fase 1: identificar nomes de OptionGroups criados via AddObject
    $optionGroups = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"OptionGroup"\s*\)') {
            $optionGroups[$Matches[1]] = $true
        }
    }
    if ($optionGroups.Count -eq 0) { return $Linhas }

    # Fase 2: processar WITH blocks de <opg>.Buttons(N), injetar .BackStyle = 0 se ausente
    $resultado = New-Object System.Collections.ArrayList
    $dentroButtons = $false
    $linhasBuffer = @()
    $idxInicio = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            if ($dentroButtons) { $linhasBuffer += $linha } else { [void]$resultado.Add($linha) }
            continue
        }

        # Detectar entrada em WITH <ref>.<optionGroupName>.Buttons(N)
        if (-not $dentroButtons) {
            $m = [regex]::Match($linha, '(?i)^\s*WITH\s+([a-zA-Z_][\w\.]*)\.Buttons\s*\(\s*\d+\s*\)\s*$')
            if ($m.Success) {
                $refCompleta = $m.Groups[1].Value
                $nomeGrupo = ($refCompleta -split '\.')[-1]
                if ($optionGroups.ContainsKey($nomeGrupo)) {
                    $dentroButtons = $true
                    $linhasBuffer = @($linha)
                    $idxInicio = $i
                    continue
                }
            }
        }

        if ($dentroButtons) {
            $linhasBuffer += $linha
            if ($linha -match '(?i)^\s*ENDWITH\b') {
                # Verificar se BackStyle ja existe no buffer
                $temBackStyle = $false
                foreach ($lb in $linhasBuffer) {
                    if ($lb -match '(?i)^\s*\.BackStyle\s*=') {
                        $temBackStyle = $true
                        break
                    }
                }

                if (-not $temBackStyle) {
                    # Determinar indentacao dos .props (olhar segunda linha do buffer)
                    $indent = ''
                    if ($linhasBuffer.Count -ge 2 -and $linhasBuffer[1] -match '^(\s*)\.') {
                        $indent = $Matches[1]
                    }
                    # Injetar .BackStyle = 0 apos a linha .Caption (se existir), senao apos a primeira prop
                    $insertIdx = -1
                    for ($j = 0; $j -lt $linhasBuffer.Count; $j++) {
                        if ($linhasBuffer[$j] -match '(?i)^\s*\.Caption\s*=') {
                            $insertIdx = $j + 1
                            break
                        }
                    }
                    if ($insertIdx -lt 0) {
                        # Sem Caption - inserir logo apos WITH (linha 1)
                        $insertIdx = 1
                    }
                    $novaProp = $indent + '.BackStyle = 0'
                    $novoBuffer = @()
                    for ($j = 0; $j -lt $linhasBuffer.Count; $j++) {
                        $novoBuffer += $linhasBuffer[$j]
                        if ($j -eq ($insertIdx - 1)) {
                            $novoBuffer += $novaProp
                        }
                    }
                    $linhasBuffer = $novoBuffer
                    Add-Correcao -Tipo "OPTIONGROUP-BUTTONS-BACKSTYLE" -Linha ($idxInicio+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Injetado .BackStyle = 0 em OptionGroup.Buttons(N) (evita clipping de caption acentuada)"
                }

                foreach ($lb in $linhasBuffer) {
                    [void]$resultado.Add($lb)
                }
                $linhasBuffer = @()
                $dentroButtons = $false
                $idxInicio = -1
                continue
            }
            continue
        }

        [void]$resultado.Add($linha)
    }

    # Flush de buffer incompleto (caso raro)
    if ($linhasBuffer.Count -gt 0) {
        foreach ($lb in $linhasBuffer) {
            [void]$resultado.Add($lb)
        }
    }

    return ,$resultado.ToArray()
}

# =============================================================================
# #87 OptionGroup.Width deve acomodar MAX(Buttons[i].Left + Buttons[i].Width) + 10
# OptionGroup com BorderStyle=0 ainda clipa conteudo; container precisa crescer
# se Buttons foram expandidos (ex: para CHR codes acentuados "Nao").
# =============================================================================
function Corrigir-OptionGroupWidthAcomodaBotoes {
    param([string[]]$Linhas)

    # Fase 1: identificar OptionGroups e seus WITH blocks
    # Coletar: nome, linha_do_Width (para modificar), valor_atual_Width
    # Tambem coletar: para cada Buttons(N) do grupo, Left+Width
    $optionGroups = @{}

    $nomeAtual = $null
    $dentroContainer = $false
    $dentroButton = $false
    $contadorEndWith = 0
    $contadorEndWithBtn = 0
    $btnLeft = 0
    $btnWidth = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]

        # Detectar AddObject de OptionGroup
        if ($l -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"OptionGroup"\s*\)') {
            $nomeAtual = $Matches[1]
            if (-not $optionGroups.ContainsKey($nomeAtual)) {
                $optionGroups[$nomeAtual] = @{
                    Name = $nomeAtual
                    WidthLine = -1
                    CurrentWidth = 0
                    MaxRight = 0
                }
            }
            continue
        }

        # Detectar entrada em WITH <...>.<nomeAtual>
        if ($nomeAtual -and -not $dentroContainer -and -not $dentroButton -and `
            $l -match "(?i)^\s*WITH\s+[\w\.]+\.$([regex]::Escape($nomeAtual))\s*$") {
            $dentroContainer = $true
            $contadorEndWith = 1
            continue
        }

        # Detectar entrada em WITH <...>.<nomeAtual>.Buttons(N)
        if ($nomeAtual -and -not $dentroContainer -and -not $dentroButton -and `
            $l -match "(?i)^\s*WITH\s+[\w\.]+\.$([regex]::Escape($nomeAtual))\.Buttons\s*\(\s*\d+\s*\)\s*$") {
            $dentroButton = $true
            $contadorEndWithBtn = 1
            $btnLeft = 0
            $btnWidth = 0
            continue
        }

        if ($dentroContainer) {
            if ($l -match '(?i)^\s*WITH\b') { $contadorEndWith++ }
            if ($l -match '(?i)^\s*ENDWITH\b') {
                $contadorEndWith--
                if ($contadorEndWith -le 0) { $dentroContainer = $false }
                continue
            }
            if ($l -match '(?i)^\s*\.Width\s*=\s*(\d+)\s*$') {
                $optionGroups[$nomeAtual].WidthLine = $i
                $optionGroups[$nomeAtual].CurrentWidth = [int]$Matches[1]
            }
            continue
        }

        if ($dentroButton) {
            if ($l -match '(?i)^\s*WITH\b') { $contadorEndWithBtn++ }
            if ($l -match '(?i)^\s*ENDWITH\b') {
                $contadorEndWithBtn--
                if ($contadorEndWithBtn -le 0) {
                    # Final do bloco Buttons â€” atualizar MaxRight
                    $direita = $btnLeft + $btnWidth
                    if ($direita -gt $optionGroups[$nomeAtual].MaxRight) {
                        $optionGroups[$nomeAtual].MaxRight = $direita
                    }
                    $dentroButton = $false
                }
                continue
            }
            if ($l -match '(?i)^\s*\.Left\s*=\s*(\d+)\s*$') {
                $btnLeft = [int]$Matches[1]
            }
            if ($l -match '(?i)^\s*\.Width\s*=\s*(\d+)\s*$') {
                $btnWidth = [int]$Matches[1]
            }
            continue
        }
    }

    # Fase 2: para cada OptionGroup, se Width < MaxRight + 10, ajustar
    $resultado = New-Object System.Collections.ArrayList
    $ajustesPorLinha = @{}
    foreach ($og in $optionGroups.Values) {
        if ($og.WidthLine -lt 0) { continue }
        if ($og.MaxRight -le 0) { continue }
        $widthNecessaria = $og.MaxRight + 10
        if ($og.CurrentWidth -lt $widthNecessaria) {
            $ajustesPorLinha[$og.WidthLine] = @{
                NomeOg = $og.Name
                Antigo = $og.CurrentWidth
                Novo = $widthNecessaria
            }
        }
    }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($ajustesPorLinha.ContainsKey($i)) {
            $info = $ajustesPorLinha[$i]
            # Preservar indentacao
            # WARNING-only desde o sweep do Erro501 (2026-10-06): o auto-fix sobrescrevia
            # larguras TRANSCRITAS do SCX legado (FormProduto: 129->134, 93->97, 151->188,
            # uma delas fixada no proprio Erro188 horas antes). A regra "Width >= botao
            # mais largo + 10" nao sabe o valor do legado e ignora AutoSize = .T. nos
            # Buttons (largura declarada nao eh a renderizada). PILAR 1: conferir no dump.
            if ($linha -match '(?i)^(\s*\.Width\s*=\s*)\d+\s*$') {
                Write-Host "[Pattern #87 WARN] linha $($i + 1): OptionGroup $($info.NomeOg).Width=$($info.Antigo) < botoes+10 ($($info.Novo)) - nao mutado" -ForegroundColor Yellow
                Add-Correcao -Tipo "WARN-87-OPTIONGROUP-WIDTH" -Linha ($i+1) -Original $linha.Trim() -Corrigido "(nao mutado - conferir Width no dump do SCX legado)" -Descricao "Pattern #87 WARNING: OptionGroup $($info.NomeOg).Width=$($info.Antigo) menor que MAX(Buttons.Left+Width)+10 = $($info.Novo). Pode clipar o ultimo botao - mas a largura costuma vir transcrita do SCX legado (PILAR 1) e Buttons com AutoSize = .T. nao usam a largura declarada. Conferir no dump antes de mexer."
            }
        }
        [void]$resultado.Add($linha)
    }

    return ,$resultado.ToArray()
}

# =============================================================================
# #61 PageFrame.TabStyle -> remover (read-only em VFP9)
# TabStyle eh definido apenas no design-time e NAO pode ser alterado via codigo.
# =============================================================================
function Corrigir-NovoRegistroSemDodefault {
    <#
    .SYNOPSIS
    Detecta NovoRegistro()/EditarRegistro() em BOs sem DODEFAULT() e adiciona.
    Sem DODEFAULT(), BusinessBase nao seta this_lEmEdicao=.T. e Salvar() falha.
    Pattern #62. Somente aplica em arquivos *BO.prg (nao FormBase/BusinessBase).
    #>
    param(
        [string[]]$Linhas,
        [string]$Arquivo = ""
    )

    # Somente aplicar em arquivos BO (nao FormBase ou BusinessBase)
    if (-not [string]::IsNullOrEmpty($Arquivo)) {
        $nomeArquivo = Split-Path -Leaf $Arquivo
        if ($nomeArquivo -notmatch '(?i)BO\.prg$' -or $nomeArquivo -match '(?i)^(formbase|businessbase)\.prg$') {
            return $Linhas
        }
    }

    $resultado = @()
    $dentroMetodo = $false
    $nomeMetodo = ""
    $primeiraLinha = $true
    $jaTemDodefault = $false
    $linhaAposProc = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta PROCEDURE NovoRegistro ou EditarRegistro (somente em *BO.prg)
        if ($linha -match '(?i)^\s*PROCEDURE\s+(NovoRegistro|EditarRegistro)\s*\(?\)?\s*$') {
            $dentroMetodo = $true
            $nomeMetodo = $Matches[1]
            $primeiraLinha = $true
            $jaTemDodefault = $false
            $linhaAposProc = $i + 1
            $resultado += $linha
            continue
        }

        if ($dentroMetodo) {
            # Verifica se DODEFAULT ja existe
            if ($linha -match '(?i)^\s*DODEFAULT\s*\(?\s*\)?\s*$') {
                $jaTemDodefault = $true
            }

            # Detecta ENDPROC
            if ($linha -match '(?i)^\s*ENDPROC\b') {
                if (-not $jaTemDodefault) {
                    # Inserir DODEFAULT() logo apos o PROCEDURE
                    $novoResultado = @()
                    for ($j = 0; $j -lt $resultado.Count; $j++) {
                        $novoResultado += $resultado[$j]
                        if ($j -eq ($linhaAposProc - 1)) {
                            # Detectar indentacao
                            $indent = "        "
                            if ($resultado[$j] -match '^(\s*)') {
                                $indent = $Matches[1] + "    "
                            }
                            $novoResultado += "${indent}DODEFAULT()"
                            Add-Correcao -Tipo "NOVO_REGISTRO_SEM_DODEFAULT" -Linha ($linhaAposProc + 1) -Original "$nomeMetodo() sem DODEFAULT()" -Corrigido "DODEFAULT() adicionado" -Descricao "$nomeMetodo sem DODEFAULT - BusinessBase.this_lEmEdicao nao seria setado"
                        }
                    }
                    $resultado = $novoResultado
                }
                $dentroMetodo = $false
            } elseif ($primeiraLinha -and $linha -match '\S') {
                $primeiraLinha = $false
            }
        }

        $resultado += $linha
    }
    return $resultado
}

function Corrigir-PageFrameTabStyle {
    <#
    .SYNOPSIS
    Remove .TabStyle de PageFrame. Propriedade read-only em VFP9.
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $pageFrameNames = [System.Collections.Generic.HashSet[string]]@()
    $insidePageFrameWith = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $remover = $false

        # Detecta AddObject de PageFrame
        if ($linha -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"PageFrame"\s*\)') {
            [void]$pageFrameNames.Add($Matches[1])
        }

        # Detecta WITH block para PageFrame (por nome ou padrao pgf_4c_)
        if ($linha -match '(?i)^\s*WITH\s+') {
            foreach ($name in $pageFrameNames) {
                if ($linha -match "(?i)\.$([regex]::Escape($name))\s*$") {
                    $insidePageFrameWith = $true
                    break
                }
            }
            # Padrao generico: WITH ... .pgf_4c_
            if ($linha -match '(?i)\.pgf_4c_\w+\s*$') {
                $insidePageFrameWith = $true
            }
        }

        # Dentro de WITH de PageFrame, remover .TabStyle
        if ($insidePageFrameWith -and $linha -match '(?i)^\s*\.TabStyle\s*=\s*\d+') {
            $remover = $true
            Add-Correcao -Tipo "PAGEFRAME_TABSTYLE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(removido)" -Descricao "PageFrame.TabStyle eh read-only em VFP9 - nao pode ser definido via codigo"
        }

        if ($linha -match '(?i)^\s*ENDWITH\b') {
            $insidePageFrameWith = $false
        }

        if (-not $remover) {
            $resultado += $linha
        }
    }
    return $resultado
}

# =============================================================================
# #63 Container BackStyle=0 com CommandButtons dentro -> BackStyle=1
# Container transparente com CommandButtons nao recebe cliques quando
# sobrepoe outro container opaco. Fix: BackStyle=1 + BackColor escuro.
# Somente containers cnt_4c_Botoes* ou cnt_4c_Saida*.
# =============================================================================
function Corrigir-ContainerTransparenteComBotoes {
    <#
    .SYNOPSIS
    Containers cnt_4c_Botoes/cnt_4c_Saida/cnt_4c_BotoesDados que hospedam
    CommandButtons CRUD DEVEM ser TRANSPARENTES (BackStyle=0). LLM frequentemente
    copia o padrao de cnt_4c_Cabecalho (opaco escuro) e aplica aos botoes,
    criando caixa cinza ao redor dos botoes que destoa do layout original.
    Remove BackStyle=1 + BackColor=RGB(100,100,100) desses containers.
    EXCECAO: cnt_4c_Cabecalho continua opaco propositalmente.
    Pattern #63 (invertido em 2026-04-16 apos licao do FormDepartamento task016).
    #>
    param([string[]]$Linhas, [string]$Arquivo = "")

    # SAFETY GUARD (2026-07-02): pattern eh CRUD-canonico. NAO aplicar em classes
    # utilitarias (FormBuscaAuxiliar precisa BackStyle=1 opaco para nao expor Picture
    # do fundo entre grid e botoes; ver Pattern #107 que forca opaco quando overlay
    # sobre grid, mas nao ativa quando container esta ABAIXO do grid como em FBA).
    if ($Arquivo -match '(?i)\\classes\\') {
        return $Linhas
    }

    # Fase 1: Identificar containers de botoes (cnt_4c_Botoes/Saida/BotoesDados)
    # que contem CommandButtons como filhos
    $containerComBotao = [System.Collections.Generic.HashSet[string]]@()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Detecta CommandButtons filhos: ...cnt_4c_Botoes.AddObject("cmd_4c_...", "CommandButton")
        if ($Linhas[$i] -match '(?i)\.(cnt_4c_(?:Botoes|Saida|BotoesDados)\w*)\.AddObject\s*\(\s*"[^"]+"\s*,\s*"CommandButton"\s*\)') {
            [void]$containerComBotao.Add($Matches[1])
        }
    }

    if ($containerComBotao.Count -eq 0) {
        return $Linhas
    }

    # Fase 2: Dentro do WITH desses containers, trocar BackStyle=1 -> BackStyle=0
    # e remover BackColor=RGB(100,100,100) (ou similar escuro)
    $resultado = @()
    $dentroWithContainer = $false
    $containerAtual = ""

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*WITH\s+') {
            foreach ($name in $containerComBotao) {
                if ($linha -match "(?i)\.$([regex]::Escape($name))\s*$") {
                    $dentroWithContainer = $true
                    $containerAtual = $name
                    break
                }
            }
        }

        if ($dentroWithContainer) {
            # Corrigir BackStyle = 1 -> BackStyle = 0 (tornar transparente)
            if ($linha -match '(?i)^(\s*)\.BackStyle\s*=\s*1\s*$') {
                $indent = $Matches[1]
                $resultado += "${indent}.BackStyle = 0"
                Add-Correcao -Tipo "CONTAINER_BOTOES_TRANSPARENTE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido ".BackStyle = 0" -Descricao "Container $containerAtual (hospeda botoes CRUD) deve ser transparente - NAO criar caixa cinza ao redor dos botoes"
                continue
            }

            # Remover BackColor escuro (RGB proximos de 0,0,0 a 90,90,90) em containers de botoes
            if ($linha -match '(?i)^(\s*)\.BackColor\s*=\s*RGB\s*\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*\)\s*$') {
                $r = [int]$Matches[2]
                $g = [int]$Matches[3]
                $b = [int]$Matches[4]
                # Se cor eh escura (soma < 300, indica cinza escuro/preto), remover linha
                if (($r + $g + $b) -lt 300) {
                    Add-Correcao -Tipo "CONTAINER_BOTOES_TRANSPARENTE" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(linha removida)" -Descricao "Container $containerAtual com BackColor escuro removido - deve ser transparente"
                    continue
                }
            }

            if ($linha -match '(?i)^\s*ENDWITH\b') {
                $dentroWithContainer = $false
                $containerAtual = ""
            }
        }

        $resultado += $linha
    }
    return $resultado
}

# =============================================================================
# #81 PageFrame.Height deve compensar Top=-29 (formula Form.Height + 29)
# Em forms frmcadastro com PageFrame oculto (Tabs=.F., Top=-29), PageFrame.Height
# DEVE ser Form.Height + 29. Senao, sobram 29px descobertos no bottom expondo
# fundo cinza nativo do form como borda indesejada.
# Licao aprendida do FormDepartamento (task016) em 2026-04-16.
# =============================================================================
function Corrigir-PageFrameHeightTop29 {
    <#
    .SYNOPSIS
    Em forms frmcadastro: se pgf_4c_Paginas tem .Top=-29 e .Height=Form.Height,
    ajusta .Height para Form.Height + 29.
    Pattern #81.
    #>
    param([string[]]$Linhas)

    # Fase 1: Descobrir Form.Height (declarado na classe do Form)
    $formHeight = $null
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Match "Height = 600" apos DEFINE CLASS (nao dentro de WITH pgf/cnt/txt)
        if ($Linhas[$i] -match '(?i)^\s*Height\s*=\s*(\d+)\s*(&&.*)?$') {
            $formHeight = [int]$Matches[1]
            break
        }
    }

    if ($null -eq $formHeight) {
        return $Linhas
    }

    $heightEsperado = $formHeight + 29

    # Fase 2: Localizar WITH THIS.pgf_4c_Paginas com Top=-29 e ajustar Height
    $resultado = @()
    $dentroWithPageFrame = $false
    $top29Detectado = $false
    $bufferLinhas = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*WITH\s+.*\.pgf_4c_Paginas\s*$') {
            $dentroWithPageFrame = $true
            $top29Detectado = $false
            $resultado += $linha
            continue
        }

        if ($dentroWithPageFrame) {
            if ($linha -match '(?i)^\s*\.Top\s*=\s*-29\s*$') {
                $top29Detectado = $true
            }

            # So corrige Height se Top=-29 ja foi visto (assumindo ordem declarativa)
            # OU se o valor atual for igual a Form.Height (sinal claro do bug)
            if ($linha -match '(?i)^(\s*)\.Height\s*=\s*(\d+)\s*(&&.*)?$') {
                $valorAtual = [int]$Matches[2]
                $indent = $Matches[1]
                if ($top29Detectado -and $valorAtual -eq $formHeight) {
                    $resultado += "${indent}.Height    = $heightEsperado"
                    Add-Correcao -Tipo "PAGEFRAME_HEIGHT_TOP29" -Linha ($i + 1) -Original $linha.Trim() -Corrigido ".Height = $heightEsperado" -Descricao "pgf_4c_Paginas.Height ajustado para Form.Height + 29 (compensa Top=-29) - elimina borda cinza no bottom"
                    continue
                }
            }

            if ($linha -match '(?i)^\s*ENDWITH\b') {
                $dentroWithPageFrame = $false
                $top29Detectado = $false
            }
        }

        $resultado += $linha
    }
    return $resultado
}

# =============================================================================
# #64 FormBuscaAuxiliar: Release antes de ler cursor -> WARNING
# Se Release() ou USE IN cursor_4c_Busca aparece ANTES de ler os valores
# do cursor, os dados sao perdidos. Nao faz auto-fix, apenas alerta.
# =============================================================================
function Corrigir-FormBuscaAuxiliarOrdem {
    <#
    .SYNOPSIS
    Detecta Release() ou USE IN cursor antes de leitura de cursor_4c_Busca.
    Emite WARNING (nao faz auto-fix).
    Pattern #64.
    #>
    param([string[]]$Linhas)

    $conteudo = $Linhas -join "`r`n"

    # Buscar blocos com FormBuscaAuxiliar
    $matches = [regex]::Matches($conteudo, '(?si)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar".*?(?=PROCEDURE\b|ENDPROC\b|\z)')

    foreach ($bloco in $matches) {
        $blocoTexto = $bloco.Value
        $blocoInicio = ($conteudo.Substring(0, $bloco.Index) -split "`r`n").Count

        # Encontrar posicoes relativas dentro do bloco
        $linhasBloco = $blocoTexto -split "`r`n"
        $posRelease = -1
        $posUseIn = -1
        $posLeitura = -1

        for ($j = 0; $j -lt $linhasBloco.Count; $j++) {
            # Release()
            if ($posRelease -eq -1 -and $linhasBloco[$j] -match '(?i)\.Release\s*\(\s*\)') {
                $posRelease = $j
            }
            # USE IN cursor_4c_Busca
            if ($posUseIn -eq -1 -and $linhasBloco[$j] -match '(?i)USE\s+IN\s+.*cursor_4c_Busca') {
                $posUseIn = $j
            }
            # Leitura de cursor: cursor_4c_Busca.campo (atribuicao)
            if ($posLeitura -eq -1 -and $linhasBloco[$j] -match '(?i)cursor_4c_Busca\.\w+' -and $linhasBloco[$j] -notmatch '(?i)^\s*\*') {
                $posLeitura = $j
            }
        }

        # Verifica se Release ou USE IN aparece ANTES da leitura
        if ($posLeitura -gt 0) {
            if ($posRelease -ge 0 -and $posRelease -lt $posLeitura) {
                $linhaAbsoluta = $blocoInicio + $posRelease
                Add-Correcao -Tipo "BUSCA_RELEASE_ANTES_LEITURA" -Linha $linhaAbsoluta -Original "Release() na linha $linhaAbsoluta, leitura na linha $($blocoInicio + $posLeitura)" -Corrigido "(WARNING - correcao manual)" -Descricao "Release() ANTES de ler cursor_4c_Busca - dados perdidos. Ordem correta: ler cursor -> Release -> USE IN"
            }
            if ($posUseIn -ge 0 -and $posUseIn -lt $posLeitura) {
                $linhaAbsoluta = $blocoInicio + $posUseIn
                Add-Correcao -Tipo "BUSCA_USEIN_ANTES_LEITURA" -Linha $linhaAbsoluta -Original "USE IN na linha $linhaAbsoluta, leitura na linha $($blocoInicio + $posLeitura)" -Corrigido "(WARNING - correcao manual)" -Descricao "USE IN cursor_4c_Busca ANTES de ler valores - cursor destruido. Ordem correta: ler cursor -> Release -> USE IN"
            }
        }
    }

    # Nao modifica o conteudo - apenas emite warnings
    return $Linhas
}

# =============================================================================
# #65 SQL column names legados que nao existem no schema real
# Detecta aliases legados comuns em queries SQL e emite WARNING.
# =============================================================================
function Corrigir-SQLColunasLegadas {
    <#
    .SYNOPSIS
    Detecta nomes de colunas legados em queries SQL que nao correspondem
    ao schema real do SQL Server. Emite WARNING (nao faz auto-fix).
    Pattern #65.
    #>
    param([string[]]$Linhas)

    # Mapeamento de nomes legados -> nomes reais no SQL Server
    $colunasLegadas = @{
        'DataAlts'  = 'dtalts'
        'HoraAlts'  = 'horaalts'
        'UsuaAlts'  = 'usuaalts'
        'DataIncs'  = 'dtincs'
    }

    # Contextos SQL: TEXT TO ... ENDTEXT ou strings com SELECT/WHERE/ORDER BY
    $dentroTextTo = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta TEXT TO ... ENDTEXT
        if ($linha -match '(?i)^\s*TEXT\s+TO\b') {
            $dentroTextTo = $true
            continue
        }
        if ($linha -match '(?i)^\s*ENDTEXT\b') {
            $dentroTextTo = $false
            continue
        }

        # Pular comentarios
        if ($linha -match '(?i)^\s*(\*|&&)') {
            continue
        }

        # Verificar se a linha esta em contexto SQL
        $ehContextoSQL = $dentroTextTo -or ($linha -match '(?i)(SELECT|WHERE|ORDER\s+BY|GROUP\s+BY|SET\s+\w+\s*=|INSERT\s+INTO|UPDATE\s+\w+\s+SET)')

        if ($ehContextoSQL) {
            foreach ($legado in $colunasLegadas.Keys) {
                # Busca case-insensitive mas exata (palavra inteira)
                if ($linha -match "(?i)\b$legado\b") {
                    $real = $colunasLegadas[$legado]
                    Add-Correcao -Tipo "SQL_COLUNA_LEGADA" -Linha ($i + 1) -Original "$legado (na linha: $($linha.Trim()))" -Corrigido "(WARNING) Usar '$real' em vez de '$legado'" -Descricao "Coluna '$legado' eh nome legado CamelCase - schema real usa '$real'"
                }
            }
        }
    }

    # Nao modifica o conteudo - apenas emite warnings
    return $Linhas
}

# =============================================================================
# #66 NVL(campo, 0) = 1 em campos BIT (LOGICAL no VFP9)
# Campos BIT do SQL Server chegam como LOGICAL (.T./.F.) no VFP9.
# NVL(campo, 0) mistura LOGICAL com NUMERIC causando type mismatch.
# IMPORTANTE: IIF() em VFP9 avalia AMBOS os ramos. Quando campo eh LOGICAL,
# o ramo NVL(campo,0) falha porque NVL nao aceita LOGICAL com default NUMERIC.
# Solucao: usar IF/ELSE/ENDIF (multi-linha) em vez de IIF.
# =============================================================================
function Corrigir-NvlBitField {
    <#
    .SYNOPSIS
    Detecta NVL(campo, 0) = 1 ou NVL(campo, 0) = 0 e expande para IF/ELSE/ENDIF
    com VARTYPE check para suportar tanto campos BIT (LOGICAL) quanto NUMERIC(1,0).
    NUNCA usar IIF() porque VFP9 avalia AMBOS os ramos causando type mismatch.
    Pattern #66.
    #>
    param([string[]]$Linhas)

    $resultado = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Pular comentarios
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # GUARD: pular se ja esta dentro de IF VARTYPE (ja foi corrigido anteriormente)
        if ($linha -match '(?i)^\s*IF\s+VARTYPE\s*\(' -and $linha -match '(?i)NVL\s*\(') {
            $resultado += $linha
            continue
        }
        # GUARD: pular IIF legado (ja corrigido em versao anterior - sera tratado manualmente)
        if ($linha -match '(?i)IIF\s*\(\s*VARTYPE\s*\(' -and $linha -match '(?i)NVL\s*\(') {
            $resultado += $linha
            continue
        }
        # GUARD IDEMPOTENCIA (2026-08-04): pular se esta linha eh o ramo ELSE de
        # um IF VARTYPE(<campo>) = "L" ja emitido por este proprio pattern.
        # Estrutura ja-corrigida:
        #   [i-3] IF VARTYPE(campo) = "L"
        #   [i-2]     target = campo
        #   [i-1] ELSE
        #   [i  ]     target = (NVL(campo, 0) = 1)   <-- linha atual
        #   [i+1] ENDIF
        # Sem esse guard, o pattern re-envolve a linha [i] gerando IF/ELSE aninhado
        # redundante a cada re-run do sweep. Bug observado em 10 arquivos apos sweep
        # 2026-08-04 (SigPdM10BO, sigopdivBO, SigPrGloTBO, sigredocBO, SigReIr1BO,
        # SigReJurBO, sigtosenBO, etc).
        if ($resultado.Count -ge 3) {
            $prev1 = $resultado[$resultado.Count - 1]  # deve ser "ELSE"
            $prev3 = $resultado[$resultado.Count - 3]  # deve ser "IF VARTYPE(...)"
            if ($prev1 -match '(?i)^\s*ELSE\s*$' -and $prev3 -match '(?i)^\s*IF\s+VARTYPE\s*\(') {
                $resultado += $linha
                continue
            }
        }

        # Detecta: <target> = NVL(campo, 0) = 1/0 ou <target> = (NVL(campo, 0) = 1/0) (assignment context)
        if ($linha -match '(?i)^(\s*)(.*?)\s*=\s*\(?\s*NVL\s*\(\s*([\w\.]+)\s*,\s*0\s*\)\s*=\s*([01])\s*\)?\s*$') {
            $indent = $Matches[1]
            $target = $Matches[2].Trim()
            $campo  = $Matches[3]
            $valor  = $Matches[4]

            if ($valor -eq "1") {
                $resultado += "${indent}IF VARTYPE($campo) = ""L"""
                $resultado += "${indent}    $target = $campo"
                $resultado += "${indent}ELSE"
                $resultado += "${indent}    $target = (NVL($campo, 0) = 1)"
                $resultado += "${indent}ENDIF"
            } else {
                $resultado += "${indent}IF VARTYPE($campo) = ""L"""
                $resultado += "${indent}    $target = !$campo"
                $resultado += "${indent}ELSE"
                $resultado += "${indent}    $target = (NVL($campo, 0) = 0)"
                $resultado += "${indent}ENDIF"
            }

            Add-Correcao -Tipo "NVL_BIT_FIELD" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "IF VARTYPE($campo)=""L"" / $target = ... / ELSE / $target = (NVL(...)) / ENDIF" -Descricao "NVL(campo,0)=valor em campo BIT. IIF avalia AMBOS ramos causando type mismatch. Expandido para IF/ELSE/ENDIF"
            continue
        }

        # Detecta: NVL(campo, 0) = 1/0 sem assignment (standalone expression - raro)
        if ($linha -match '(?i)NVL\s*\(\s*([\w\.]+)\s*,\s*0\s*\)\s*=\s*([01])') {
            $campo = $Matches[1]
            $valor = $Matches[2]

            # Sem contexto de assignment, emitir warning para revisao manual
            Add-Correcao -Tipo "NVL_BIT_FIELD_WARN" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(revisar manualmente)" -Descricao "NVL(campo,0)=$valor sem assignment detectado. IIF nao eh seguro (avalia ambos ramos). Converter para IF/ELSE/ENDIF manualmente"
            $resultado += $linha
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# #67 Wrong F4 key code (63 instead of 115) em KeyPress handlers
# VFP9 KeyPress: F4=115, F5=116. Code 63 is '?' (ASCII).
# Claude sometimes generates 63 for F4 which is wrong.
# =============================================================================
function Corrigir-F4KeyCode {
    <#
    .SYNOPSIS
    Detecta par_nKeyCode = 63 em KeyPress handlers e substitui por
    par_nKeyCode = 115 (F4 correto) ou INLIST com codigos corretos.
    Pattern #67.
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $dentroKeyPress = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta inicio de PROCEDURE KeyPress handler
        if ($linha -match '(?i)^\s*PROCEDURE\s+\w*KeyPress\b') {
            $dentroKeyPress = $true
        }

        # Detecta fim de PROCEDURE
        if ($dentroKeyPress -and $linha -match '(?i)^\s*ENDPROC\b') {
            $dentroKeyPress = $false
        }

        # Dentro de um KeyPress handler, corrigir par_nKeyCode = 63
        if ($dentroKeyPress) {
            # Caso 1: par_nKeyCode = 63 OR ... (parte de expressao maior)
            if ($linha -match '(?i)par_nKeyCode\s*=\s*63\s+OR\b') {
                $linhaCorrigida = $linha -replace '(?i)par_nKeyCode\s*=\s*63', 'par_nKeyCode = 115'
                $resultado += $linhaCorrigida
                Add-Correcao -Tipo "F4_KEYCODE_ERRADO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $linhaCorrigida.Trim() -Descricao "F4 key code corrigido: 63 (?) -> 115 (F4). VFP9 KeyPress: F4=115, F5=116"
                continue
            }
            # Caso 2: par_nKeyCode = 63 isolado (sem OR depois)
            if ($linha -match '(?i)par_nKeyCode\s*=\s*63\b' -and $linha -notmatch '(?i)par_nKeyCode\s*=\s*63\s+OR\b') {
                $linhaCorrigida = $linha -replace '(?i)par_nKeyCode\s*=\s*63', 'par_nKeyCode = 115'
                $resultado += $linhaCorrigida
                Add-Correcao -Tipo "F4_KEYCODE_ERRADO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $linhaCorrigida.Trim() -Descricao "F4 key code corrigido: 63 (?) -> 115 (F4). VFP9 KeyPress: F4=115, F5=116"
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-ValidandoUIGuard {
    <#
    .SYNOPSIS
    Adiciona guard TYPE() para gb_4c_ValidandoUI no inicio de InicializarForm.
    Pattern #70.

    .DESCRIPTION
    Forms que usam gb_4c_ValidandoUI (variavel global do TesteAutomatico) DEVEM
    ter um guard no inicio de InicializarForm para declarar a variavel se nao existir.
    Sem isso, o form abre com erro "Variable GB_4C_VALIDANDOUI is not found" em runtime normal.

    Detecta: gb_4c_ValidandoUI usado no arquivo SEM guard TYPE("gb_4c_ValidandoUI")
    em InicializarForm.
    Corrige: Adiciona o guard apos as declaracoes LOCAL de InicializarForm.
    #>
    param([string[]]$Linhas)

    $conteudo = $Linhas -join "`r`n"

    # So aplica se o arquivo usa gb_4c_ValidandoUI mas NAO tem guard TYPE
    if ($conteudo -notmatch 'gb_4c_ValidandoUI') {
        return $Linhas
    }
    if ($conteudo -match 'TYPE\s*\(\s*"gb_4c_ValidandoUI"\s*\)') {
        return $Linhas
    }

    # Encontrar PROCEDURE InicializarForm
    $resultado = @()
    $dentroInicializarForm = $false
    $guardInserido = $false
    $ultimaLinhaLocal = -1
    $linhaInicioProc = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*PROCEDURE\s+InicializarForm\b') {
            $dentroInicializarForm = $true
            $linhaInicioProc = $i
            $ultimaLinhaLocal = $i  # fallback: inserir logo apos PROCEDURE
        }
        if ($dentroInicializarForm -and -not $guardInserido) {
            # Rastrear ultima linha LOCAL
            if ($Linhas[$i] -match '(?i)^\s*LOCAL\s+') {
                $ultimaLinhaLocal = $i
            }
            # Detectar inicio do TRY ou primeira linha de codigo (nao-LOCAL, nao-comentario, nao-vazia)
            if ($i -gt $linhaInicioProc -and $Linhas[$i] -match '(?i)^\s*(TRY|IF |DO |THIS\.|DODEFAULT|loc_|STORE|RETURN)') {
                # Inserir guard ANTES desta linha, APOS a ultima LOCAL
                $insertPos = $ultimaLinhaLocal + 1
                # Adicionar tudo ate insertPos
                for ($j = $resultado.Count; $j -le $insertPos - 1; $j++) {
                    # ja foi adicionado no loop anterior
                }
                # Inserir as linhas de guard
                $guardLines = @(
                    "",
                    "        IF TYPE(""gb_4c_ValidandoUI"") != ""L""",
                    "            PUBLIC gb_4c_ValidandoUI",
                    "            gb_4c_ValidandoUI = .F.",
                    "        ENDIF",
                    ""
                )
                # Rebuild: tudo ate $ultimaLinhaLocal ja esta no $resultado
                # Agora adicionar guard + linha atual
                $novoResultado = @()
                for ($k = 0; $k -lt $resultado.Count; $k++) {
                    $novoResultado += $resultado[$k]
                }
                # Adicionar linhas desde resultado.Count ate $i-1 (se houver)
                for ($k = $resultado.Count; $k -lt $i; $k++) {
                    $novoResultado += $Linhas[$k]
                }
                # Se insertPos esta entre resultado.Count e $i, precisamos inserir no ponto certo
                # Simplificar: reconstruir do zero
                $novoResultado = @()
                for ($k = 0; $k -le $ultimaLinhaLocal; $k++) {
                    $novoResultado += $Linhas[$k]
                }
                $novoResultado += $guardLines
                for ($k = $ultimaLinhaLocal + 1; $k -lt $Linhas.Count; $k++) {
                    $novoResultado += $Linhas[$k]
                }

                Add-Correcao -Tipo "VALIDANDOUI_GUARD" -Linha ($ultimaLinhaLocal + 2) -Original "(sem guard TYPE para gb_4c_ValidandoUI)" -Corrigido "IF TYPE(""gb_4c_ValidandoUI"") != ""L"" ... ENDIF" -Descricao "Guard gb_4c_ValidandoUI adicionado em InicializarForm (Pattern #70)"

                return $novoResultado
            }
        }
        if ($dentroInicializarForm -and $Linhas[$i] -match '(?i)^\s*ENDPROC\b') {
            $dentroInicializarForm = $false
        }
        $resultado += $Linhas[$i]
    }

    return $Linhas
}

# =============================================================================
# #72 CREATE CURSOR campo N(1,0) onde schema.sql diz BIT -> L
# BIT columns in SQL Server map to LOGICAL in VFP9, not NUMERIC(1,0).
# Also fixes Check1.Value = 0 -> .F. and Check1.Value = 1 -> .T. for BIT fields.
# =============================================================================

# Cache global para evitar re-leitura do schema.sql em cada chamada
$script:BitColumnsCache = $null

function Get-BitColumnsFromSchema {
    <#
    .SYNOPSIS
    Parses schema.sql to build a HashSet of column names that are BIT type.
    Caches the result for subsequent calls.
    #>
    if ($null -ne $script:BitColumnsCache) {
        return $script:BitColumnsCache
    }

    $schemaPath = Join-Path (Get-RaizRepo4c) "docs\schema.sql"
    $bitColumns = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)

    if (-not (Test-Path $schemaPath)) {
        Write-Host "  AVISO: schema.sql nao encontrado em $schemaPath - Pattern #72 ignorado" -ForegroundColor Yellow
        $script:BitColumnsCache = $bitColumns
        return $bitColumns
    }

    try {
        # schema.sql is UTF-16 encoded
        $schemaContent = Get-Content -Path $schemaPath -Encoding Unicode -Raw

        # Parse [column_name] [bit] patterns
        $matches = [regex]::Matches($schemaContent, '\[(\w+)\]\s+\[bit\]', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        foreach ($m in $matches) {
            $colName = $m.Groups[1].Value
            [void]$bitColumns.Add($colName)
        }

        Write-Host "  Schema BIT columns carregadas: $($bitColumns.Count) colunas" -ForegroundColor Gray
    }
    catch {
        Write-Host "  AVISO: Erro ao ler schema.sql: $($_.Exception.Message)" -ForegroundColor Yellow
    }

    $script:BitColumnsCache = $bitColumns
    return $bitColumns
}

function Corrigir-CursorBitFields {
    <#
    .SYNOPSIS
    Detecta campos N(1,0) em CREATE CURSOR que sao BIT no schema.sql e corrige para L.
    Tambem corrige Check1.Value = 0 -> .F. e Check1.Value = 1 -> .T. para campos BIT.
    Pattern #72.
    #>
    param([string[]]$Linhas)

    $bitColumns = Get-BitColumnsFromSchema
    if ($bitColumns.Count -eq 0) {
        return $Linhas
    }

    $resultado = @()
    $dentroCreateCursor = $false
    $bitFieldsEncontrados = New-Object System.Collections.Generic.HashSet[string]([System.StringComparer]::OrdinalIgnoreCase)

    # Pass 1: Fix N(1,0) -> L in CREATE CURSOR for BIT columns
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Pular comentarios
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar inicio de CREATE CURSOR
        if ($linha -match '(?i)CREATE\s+CURSOR\s+') {
            $dentroCreateCursor = $true
        }

        if ($dentroCreateCursor) {
            # Detectar campo com N(1,0) ou N(1, 0)
            if ($linha -match '(?i)^\s*(\w+)\s+N\s*\(\s*1\s*,\s*0\s*\)') {
                $fieldName = $Matches[1]
                if ($bitColumns.Contains($fieldName)) {
                    $linhaOriginal = $linha
                    $linha = $linha -replace '(?i)N\s*\(\s*1\s*,\s*0\s*\)', 'L'
                    [void]$bitFieldsEncontrados.Add($fieldName)

                    Add-Correcao -Tipo "CURSOR_BIT_FIELD" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Campo $fieldName eh BIT no schema.sql -> tipo L (LOGICAL) no cursor (Pattern #72)"
                }
            }

            # Detectar fim do CREATE CURSOR (linha sem ;\ de continuacao ou com ) final)
            if ($linha -match '\)\s*$' -and $linha -notmatch ';\s*$') {
                $dentroCreateCursor = $false
            }
            # Tambem finalizar se a linha nao termina com ;
            if ($linha -notmatch ';\s*\\?\s*$' -and $linha -notmatch '(?i)CREATE\s+CURSOR') {
                $dentroCreateCursor = $false
            }
        }

        $resultado += $linha
    }

    # Pass 2: Fix Check1.Value = 0 -> .F. and Check1.Value = 1 -> .T. for BIT fields
    # Only if we found BIT fields in this file
    if ($bitFieldsEncontrados.Count -gt 0) {
        $resultado2 = @()
        for ($i = 0; $i -lt $resultado.Count; $i++) {
            $linha = $resultado[$i]

            # Pular comentarios
            if ($linha -match '(?i)^\s*(\*|&&)') {
                $resultado2 += $linha
                continue
            }

            # Detectar Check1.Value = 0 ou .Value = 0 (near checkbox assignments)
            if ($linha -match '(?i)(Check\d*\.Value|\.Value)\s*=\s*0\s*$') {
                $linhaOriginal = $linha
                $linha = $linha -replace '(?i)(\.Value\s*=\s*)0\s*$', '${1}.F.'

                Add-Correcao -Tipo "CURSOR_BIT_FIELD" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Check1.Value = 0 -> .F. para campo BIT (LOGICAL) (Pattern #72)"
            }
            elseif ($linha -match '(?i)(Check\d*\.Value|\.Value)\s*=\s*1\s*$') {
                $linhaOriginal = $linha
                $linha = $linha -replace '(?i)(\.Value\s*=\s*)1\s*$', '${1}.T.'

                Add-Correcao -Tipo "CURSOR_BIT_FIELD" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "Check1.Value = 1 -> .T. para campo BIT (LOGICAL) (Pattern #72)"
            }

            $resultado2 += $linha
        }
        return $resultado2
    }

    return $resultado
}

# =============================================================================
# #73 BOParaForm CheckBox.Value = (expressao logica) -> IIF(..., 1, 0)
# Quando CorretorAuto #47 define CheckBox.Value como NUMERICO (0/1),
# BOParaForm deve atribuir NUMERICO, nao LOGICAL.
# ERRADO: chk.Value = (loc_oBO.this_nXxx = 1)   <- atribui .T./.F. (LOGICAL)
# CORRETO: chk.Value = IIF(loc_oBO.this_nXxx = 1, 1, 0)  <- atribui 1/0 (NUMERIC)
# =============================================================================
function Corrigir-BOParaFormCheckBoxLogico {
    <#
    .SYNOPSIS
    Detecta .Value = (expressao) em BOParaForm onde expressao eh comparacao logica
    e converte para IIF(expressao, 1, 0) para manter tipo NUMERICO.
    Pattern #73.
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $dentroBOParaForm = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Pular comentarios
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar inicio/fim de BOParaForm
        if ($linha -match '(?i)PROCEDURE\s+BOParaForm') {
            $dentroBOParaForm = $true
        }
        if ($dentroBOParaForm -and $linha -match '(?i)^(\s*)ENDPROC') {
            $dentroBOParaForm = $false
        }

        if ($dentroBOParaForm) {
            # Detecta: xxx.Value = (loc_oBO.this_xxx = 1) ou similar
            # Pattern: .Value = (algo = algo)  onde o resultado seria LOGICAL
            # GUARD: pular se ja tem IIF
            if ($linha -notmatch '(?i)IIF\s*\(' -and $linha -match '(?i)(\.Value\s*=\s*)\(([^)]+)\)\s*$') {
                # Erro501: guardar o match INTEIRO e o indice AGORA. O "-match" do teste
                # abaixo SOBRESCREVE $Matches (vira so "= 1"), e o replace antigo trocava
                # "= 1" por ".Value = IIF(...)" -> chk.Value = (bo.x .Value = IIF(bo.x = 1, 1, 0))
                # = "Unknown member THIS_NX" em runtime ao clicar Alterar.
                $matchInteiro = $Matches[0]
                $prefix = $Matches[1]
                $expr = $Matches[2]

                # Verificar se a expressao contem comparacao (= 1, = 0, etc.)
                if ($expr -match '=\s*[01]' -or $expr -match '(?i)=\s*\.T\.' -or $expr -match '(?i)=\s*\.F\.') {
                    $linhaOriginal = $linha
                    $novoValor = "IIF($expr, 1, 0)"
                    $idx = $linha.LastIndexOf($matchInteiro)
                    $linha = $linha.Substring(0, $idx) + $prefix + $novoValor

                    Add-Correcao -Tipo "BOPARAFORM_CHECKBOX_LOGICO" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "BOParaForm CheckBox.Value = (expr logica) atribui LOGICAL. Convertido para IIF(expr, 1, 0) para manter NUMERICO (Pattern #73)"
                }
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #68: Container.BorderStyle nao existe em VFP9
# Container tem BorderWidth mas NAO tem BorderStyle (propriedade de CommandGroup/OptionGroup).
# Detecta .BorderStyle dentro de contexto AddObject("xxx", "Container") e REMOVE a linha.
# =============================================================================
function Corrigir-ContainerBorderStyle {
    param([string[]]$Linhas)

    $resultado = @()
    # Erro501: decide pelo WITH MAIS INTERNO (ver Get-ClassePorNomeAddObject). Antes
    # qualquer WITH aninhado depois de um AddObject "Container" contava como Container.
    $classes = Get-ClassePorNomeAddObject -Linhas $Linhas
    $pilha = New-Object System.Collections.Stack

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Pular comentarios
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        $alvo = Get-AlvoDoWith -Linha $linha
        if ($null -ne $alvo) { $pilha.Push($alvo) }
        elseif ($linha -match '(?i)^\s*ENDWITH\b' -and $pilha.Count -gt 0) { [void]$pilha.Pop() }
        $dentroContainer = ($pilha.Count -gt 0 -and $classes[$pilha.Peek()] -eq 'container')

        # Remover .BorderStyle so quando o alvo do WITH interno eh Container
        if ($dentroContainer -and $linha -match '(?i)^\s*\.BorderStyle\s*=') {
            Add-Correcao -Tipo "CONTAINER-BORDERSTYLE" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Removido .BorderStyle de Container (propriedade nao existe em VFP9)"
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #70: Validar() -> ValidarDados() (task017)
# BusinessBase.Salvar chama THIS.ValidarDados(); Validar() eh silenciosamente pulado.
# =============================================================================
function Corrigir-ValidarParaValidarDados {
    param([string[]]$Linhas)

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Pular comentarios
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar "PROTECTED PROCEDURE Validar()" ou "PROCEDURE Validar()" (sem Dados)
        if ($linha -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+Validar\s*\(\s*\)\s*$') {
            $nova = $linha -replace '(?i)\bValidar\s*\(\s*\)', 'ValidarDados()'
            Add-Correcao -Tipo "VALIDAR-VALIDARDADOS" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Renomeado Validar() -> ValidarDados() (hook correto do BusinessBase.Salvar)"
            $resultado += $nova
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #71: IIF() com numerico direto sem comparacao (task017)
# IIF(THIS.this_nFlag, '1', '0') -> IIF(THIS.this_nFlag = 1, '1', '0')
# =============================================================================
function Corrigir-IIFNumericoSemComparacao {
    param([string[]]$Linhas)

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar IIF(THIS.this_n<nome>, '1', '0') e IIF(THIS.this_n<nome>, '0', '1')
        $pattern = "(?i)IIF\s*\(\s*(THIS\.this_n\w+)\s*,\s*('[01]')\s*,\s*('[01]')\s*\)"
        if ($linha -match $pattern) {
            $nova = [regex]::Replace($linha, $pattern, {
                param($m)
                "IIF($($m.Groups[1].Value) = 1, $($m.Groups[2].Value), $($m.Groups[3].Value))"
            })
            if ($nova -ne $linha) {
                Add-Correcao -Tipo "IIF-NUMERICO-COMPARACAO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "IIF(this_n*, ...) precisa comparacao explicita (= 1) para gerar LOGICAL"
                $resultado += $nova
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #72: this_n* com NVL(col,0)=1 (converte para LOGICAL) (task017)
# THIS.this_nFlag = (NVL(col, 0) = 1) -> THIS.this_nFlag = NVL(col, 0)
# =============================================================================
function Corrigir-NumericoPreservaTipo {
    param([string[]]$Linhas)

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar: THIS.this_n<nome> = (NVL(col, 0) = 1) [com ou sem parenteses externos]
        $pattern = '(?i)(THIS\.this_n\w+)\s*=\s*\(?\s*NVL\s*\(\s*(\w+)\s*,\s*0\s*\)\s*=\s*1\s*\)?'
        if ($linha -match $pattern) {
            $nova = [regex]::Replace($linha, $pattern, '$1 = NVL($2, 0)')
            Add-Correcao -Tipo "NUMERICO-PRESERVA-TIPO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "this_n* com NVL(col,0)=1 converteria para LOGICAL; simplificado para NVL(col, 0)"
            $resultado += $nova
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #73: CheckBox AddObject init .Value=.F./.T. (task017)
# Complementa #47. Converte init para .Value=0/1 (NUMERIC).
# =============================================================================
function Corrigir-CheckBoxInitLogico {
    param([string[]]$Linhas)

    $resultado = @()
    $dentroCheckBox = $false
    $contadorEndWith = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        if ($linha -match '(?i)AddObject\s*\(\s*"(chk_4c_\w+)"\s*,\s*"CheckBox"\s*\)') {
            $dentroCheckBox = $true
            $contadorEndWith = 0
        }

        if ($dentroCheckBox -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWith++
        }

        if ($dentroCheckBox -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWith--
            if ($contadorEndWith -le 0) {
                $dentroCheckBox = $false
            }
        }

        if ($dentroCheckBox -and $linha -match '(?i)^\s*\.Value\s*=\s*\.F\.\s*$') {
            $nova = $linha -replace '(?i)\.F\.', '0'
            Add-Correcao -Tipo "CHECKBOX-INIT-LOGICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "CheckBox init .Value=.F. -> .Value=0 (consistencia com LimparCampos NUMERIC)"
            $resultado += $nova
            continue
        }

        if ($dentroCheckBox -and $linha -match '(?i)^\s*\.Value\s*=\s*\.T\.\s*$') {
            $nova = $linha -replace '(?i)\.T\.', '1'
            Add-Correcao -Tipo "CHECKBOX-INIT-LOGICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "CheckBox init .Value=.T. -> .Value=1"
            $resultado += $nova
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #74: BINDEVENT "LostFocus" em handler lookup FormBuscaAuxiliar (task017/018)
# WARNING-only desde 2026-10-06 (sweep Erro501). Antes trocava LostFocus -> KeyPress e
# desfazia consertos manuais (regras #35/#37 escolhem LostFocus de proposito).
# =============================================================================
function Corrigir-LostFocusLookupBusca {
    param([string[]]$Linhas)

    # Coleta handlers de lookup por 4 heuristicas (mais larga que antes):
    #   (a) PROCEDURE cujo corpo contem CREATEOBJECT("FormBuscaAuxiliar")
    #   (b) Nome da PROCEDURE contem "Lookup" (ex: AbrirLookupCor, UsuarsLookupLostFocus)
    #   (c) Nome da PROCEDURE contem "Validar" E o arquivo inteiro tem FormBuscaAuxiliar
    #   (d) Nome da PROCEDURE termina em "LostFocus" (ex: UsuarsLostFocus) â€” gerador
    #       tende a nomear handlers assim mesmo sem ser lookup; o trigger aqui eh
    #       que BINDEVENT LostFocus raramente eh o que se quer (KeyPress eh melhor)
    # Motivo: tasks 017-022 tiveram lookups usando LostFocus que escapavam porque
    # o CREATEOBJECT estava em AbrirLookupXxx, nao no handler BINDEVENT. Heuristica
    # (d) pega o caso de task016 (UsuarsLostFocus) que nao caia em (a/b/c).
    $arquivoTemFormBusca = (($Linhas -join "`n") -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"')

    $handlersLookup = @()
    $procNome = $null
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)^\s*PROCEDURE\s+(\w+)') {
            $procNome = $Matches[1]
            # (b) nome contem Lookup
            if ($procNome -match '(?i)Lookup' -and $handlersLookup -notcontains $procNome) {
                $handlersLookup += $procNome
            }
            # (c) nome contem Validar e arquivo tem FormBuscaAuxiliar
            if ($procNome -match '(?i)Validar' -and $arquivoTemFormBusca -and $handlersLookup -notcontains $procNome) {
                $handlersLookup += $procNome
            }
            # (d) nome termina em "LostFocus" (ex: UsuarsLostFocus)
            if ($procNome -match '(?i)LostFocus$' -and $handlersLookup -notcontains $procNome) {
                $handlersLookup += $procNome
            }
        }
        # (a) body tem CREATEOBJECT FormBuscaAuxiliar
        if ($procNome -and $l -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
            if ($handlersLookup -notcontains $procNome) {
                $handlersLookup += $procNome
            }
        }
    }

    if ($handlersLookup.Count -eq 0) { return $Linhas }

    # Erro501 (sweep 2026-10-06): trocar o evento SEM trocar a assinatura do handler
    # gera codigo QUEBRADO - BINDEVENT KeyPress passa (nKeyCode, nShiftAltCtrl) e o
    # handler sem esses parametros estoura em runtime a cada tecla (regra #3). E o
    # LostFocus em lookup eh DESENHO, nao defeito: regras #35/#37 (Erro172/173) o
    # escolheram de proposito, com guarda de reentrancia. No sweep o #74 desfez esses
    # consertos no Formgpd e no FormProduto (4 BINDEVENTs). Agora so muta quando o
    # handler JA declara 2+ parametros (assinatura de KeyPress); senao vira WARNING.
    $paramsPorHandler = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mp = [regex]::Match($Linhas[$i], '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?PROCEDURE\s+(\w+)\s*(\(([^)]*)\))?')
        if (-not $mp.Success) { continue }
        $lista = $mp.Groups[3].Value
        if (-not $mp.Groups[2].Success) {
            # sem parenteses: procurar LPARAMETERS/PARAMETERS nas linhas seguintes
            for ($k = $i + 1; $k -lt [Math]::Min($i + 6, $Linhas.Count); $k++) {
                $ml = [regex]::Match($Linhas[$k], '(?i)^\s*L?PARAMETERS\s+(.+)$')
                if ($ml.Success) { $lista = $ml.Groups[1].Value; break }
                if ($Linhas[$k] -match '(?i)^\s*(PROCEDURE|ENDPROC|FUNCTION)\b') { break }
            }
        }
        $n = @($lista -split ',' | ? { $_.Trim() -ne '' }).Count
        $paramsPorHandler[$mp.Groups[1].Value.ToUpper()] = $n
    }

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # BINDEVENT(..., "LostFocus", ..., "<handlerLookup>")
        $m = [regex]::Match($linha, '(?i)BINDEVENT\s*\([^,]+,\s*"LostFocus"\s*,\s*[^,]+,\s*"(\w+)"')
        if ($m.Success -and $handlersLookup -contains $m.Groups[1].Value) {
            # WARNING-only: nem a assinatura decide. FormProduto.ValidarCodigoProdutoDados declara
            # (par_nKeyCode, par_nShiftAltCtrl) e mesmo assim eh ligado a LostFocus DE PROPOSITO,
            # com comentario dizendo por que (Erro182). A escolha do evento eh de quem escreveu.
            $nParams = $paramsPorHandler[$m.Groups[1].Value.ToUpper()]
            $motivo = if ($nParams -lt 2) { "o handler nao declara (par_nKeyCode, par_nShiftAltCtrl) e estouraria em runtime a cada tecla (regra #3)" } else { "a escolha do evento eh de desenho, nao de sintaxe" }
            Write-Host "[Pattern #74 WARN] linha $($i + 1): $($m.Groups[1].Value) em LostFocus - nao mutado" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-74-LOSTFOCUS-LOOKUP" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(nao mutado - LostFocus em lookup eh desenho, regras #35/#37)" -Descricao ("Pattern #74 WARNING: BINDEVENT LostFocus em handler de lookup $($m.Groups[1].Value). NAO trocado para KeyPress: " + $motivo + ". LostFocus em lookup eh o desenho das regras #35/#37 (com guarda de reentrancia) - conferir se ha a guarda, nao trocar o evento. Rebaixado a WARNING no sweep do Erro501 (2026-10-06), depois de desfazer os consertos do Formgpd e do FormProduto.")
            $resultado += $linha
            continue
        }
        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #75: ALLTRIM em campo numerico (task018)
# Envolve com TRANSFORM quando controle tem .Value = <numero> no AddObject.
# =============================================================================
function Corrigir-ALLTRIMCampoNumerico {
    param([string[]]$Linhas)

    # Fase 1: detectar controles numericos (AddObject + .Value = numero)
    $controlesNumericos = @{}
    $ultimoControle = $null
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)AddObject\s*\(\s*"(txt_4c_\w+|obj_4c_\w+)"\s*,\s*"(TextBox|Spinner)"\s*\)') {
            $ultimoControle = $Matches[1]
        }
        if ($ultimoControle -and $l -match '(?i)^\s*\.Value\s*=\s*(\d+)\s*$') {
            $controlesNumericos[$ultimoControle] = $true
            $ultimoControle = $null
        }
        if ($l -match '(?i)^\s*ENDWITH') {
            $ultimoControle = $null
        }
    }

    if ($controlesNumericos.Count -eq 0) { return $Linhas }

    # Fase 2: detectar ALLTRIM(<qualquer_coisa>.<controle_numerico>.Value) sem TRANSFORM
    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        $nova = $linha
        foreach ($ctrl in $controlesNumericos.Keys) {
            $padrao = "(?i)ALLTRIM\s*\(\s*([a-zA-Z_][\w\.]*\.$ctrl\.Value)\s*\)"
            if ($nova -match $padrao -and $nova -notmatch "(?i)ALLTRIM\s*\(\s*TRANSFORM") {
                $nova = [regex]::Replace($nova, $padrao, 'ALLTRIM(TRANSFORM($1))')
                Add-Correcao -Tipo "ALLTRIM-NUMERICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "ALLTRIM em $ctrl (numerico) -> ALLTRIM(TRANSFORM(...))"
            }
        }

        $resultado += $nova
    }

    return $resultado
}

# =============================================================================
# Pattern #76: cmd_4c_Encerrar.Caption errado (task018)
# Normaliza Caption "X"/"Sair"/"" para "Encerrar".
# =============================================================================
function Corrigir-EncerrarCaptionX {
    param([string[]]$Linhas)

    $resultado = @()
    $dentroEncerrar = $false
    $contadorEndWith = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        if ($linha -match '(?i)AddObject\s*\(\s*"cmd_4c_Encerrar"\s*,\s*"CommandButton"\s*\)') {
            $dentroEncerrar = $true
            $contadorEndWith = 0
        }

        if ($dentroEncerrar -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWith++
        }
        if ($dentroEncerrar -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWith--
            if ($contadorEndWith -le 0) {
                $dentroEncerrar = $false
            }
        }

        if ($dentroEncerrar -and $linha -match '(?i)^\s*\.Caption\s*=\s*"(X|Sair|)"\s*$') {
            $nova = $linha -replace '(?i)"(X|Sair|)"', '"Encerrar"'
            Add-Correcao -Tipo "ENCERRAR-CAPTION" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cmd_4c_Encerrar.Caption -> 'Encerrar' (padrao CRUD FormCor/FormMoe)"
            $resultado += $nova
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-CntBotoesLeft542 {
    param([string[]]$Linhas, [string]$Arquivo = "")

    # SAFETY GUARD (2026-07-02): pattern eh CRUD-canonico (form 1000px).
    # NAO aplicar em classes utilitarias (FormBuscaAuxiliar, FormBuscaSimples, FormErro etc)
    # que tem Width menor e ficariam com container fora da tela.
    if ($Arquivo -match '(?i)\\classes\\') {
        return $Linhas
    }

    # SAFETY GUARD v2 (2026-09-04, Erro145-v2): Left=542 assume container com os 5
    # botoes CRUD canonicos (5..305, terminando em 917 onde comeca cnt_4c_Saida).
    # Container com botao EXTRA (ex: Formacg tem cmd_4c_CopiarAcesso) precisa comecar
    # mais a esquerda para caber o botao adicional — forcar 542 empurra o ultimo botao
    # para fora/por cima do Encerrar. Mesmo criterio do Pattern #182 v2.
    $conteudoCnt = $Linhas -join "`n"
    $canonicosCnt = @('cmd_4c_incluir','cmd_4c_visualizar','cmd_4c_consultar','cmd_4c_alterar',
                      'cmd_4c_excluir','cmd_4c_buscar','cmd_4c_encerrar')
    $extrasCnt = @()
    foreach ($m in [regex]::Matches($conteudoCnt, '(?i)cnt_4c_Botoes\.AddObject\s*\(\s*"(cmd_4c_\w+)"')) {
        if ($canonicosCnt -notcontains $m.Groups[1].Value.ToLower()) { $extrasCnt += $m.Groups[1].Value }
    }
    if ($extrasCnt.Count -gt 0) {
        $lstExtras = ($extrasCnt | Select-Object -Unique) -join ", "
        Add-Correcao -Tipo "WARN-CNT-BOTOES-LEFT-BOTAO-EXTRA" -Linha 0 `
            -Original "cnt_4c_Botoes com botao extra: $lstExtras" `
            -Corrigido "(auto-fix Left=542 suprimido — container precisa de mais largura)" `
            -Descricao ("cnt_4c_Botoes contem botao(oes) EXTRA ($lstExtras) alem dos CRUD canonicos, entao Left=542 " +
                "(que assume 5 botoes terminando em 917) NAO se aplica — o container precisa comecar mais a esquerda. " +
                "Auto-fix suprimido. REVISAR MANUAL junto com Pattern #182 v2. Ref Formacg: Left=390, Width=540, " +
                "CopiarAcesso=5 e bloco CRUD em 152/227/302/377/452 (abs 542..917). Origem: Erro145-v2 (2026-09-04).")
        Write-Host "[CNT-BOTOES-LEFT-542 WARN] cnt_4c_Botoes tem botao extra ($lstExtras) - auto-fix de Left suprimido" -ForegroundColor Yellow
        return $Linhas
    }

    # Detecta AddObject("cnt_4c_Botoes", "Container") + linha posterior com .Left = <qualquer valor != 542>
    # Requer estar dentro do WITH cnt_4c_Botoes (nao de outro container)
    $resultado = @()
    $dentroCntBotoes = $false
    $contadorEndWith = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        if ($linha -match '(?i)AddObject\s*\(\s*"cnt_4c_Botoes"\s*,\s*"Container"\s*\)') {
            $dentroCntBotoes = $true
            $contadorEndWith = 0
        }

        if ($dentroCntBotoes -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWith++
        }
        if ($dentroCntBotoes -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWith--
            if ($contadorEndWith -le 0) {
                $dentroCntBotoes = $false
            }
        }

        # Detectar .Left = <numero != 542> dentro do WITH cnt_4c_Botoes
        # ATENCAO: `$contadorEndWith -le 1` restringe a regra ao WITH do PROPRIO
        # container (profundidade 1). Os CommandButtons CRUD sao criados DENTRO
        # dele (`WITH .cmd_4c_Incluir` = profundidade 2) e sem esse guard todo
        # `.Left` dos botoes virava 542 — o Pattern #182 devolvia 5/80/155/230/305
        # logo depois, entao o arquivo convergia na mesma execucao, mas o log
        # enchia de par 542 -> 5 e o defeito ficava mascarado. Mesmo bug do
        # `Corrigir-CntSaidaCanonico` (ver CNT-SAIDA (v2) em corretor-patterns.md).
        # CLAUDE.md #10: cnt_4c_Botoes.Left = 542 e botoes com Left RELATIVO.
        if ($dentroCntBotoes -and $contadorEndWith -le 1 -and $linha -match '(?i)^(\s*\.Left\s*=\s*)(\d+)\s*$') {
            $indent = $Matches[1]
            $valor = [int]$Matches[2]
            if ($valor -ne 542) {
                $nova = "$indent 542"
                Add-Correcao -Tipo "CNT-BOTOES-LEFT-542" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cnt_4c_Botoes.Left=$valor -> 542 (padrao canonico form 1000px)"
                $resultado += $nova
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PagePictureFrmCadastro {
    param([string[]]$Linhas, [string]$Arquivo)

    # So aplica em forms frmcadastro (pasta cadastros\ no path)
    if ($Arquivo -notmatch '(?i)\\forms\\cadastros\\') {
        return $Linhas
    }

    $resultado = New-Object System.Collections.ArrayList
    $dentroPageFrame = $false
    $contadorEndWith = 0
    $page1PictureInserido = $false
    $page2PictureInserido = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            [void]$resultado.Add($linha)
            continue
        }

        # Entrando em WITH THIS.pgf_4c_Paginas
        if ($linha -match '(?i)^\s*WITH\s+THIS\.pgf_4c_Paginas\s*$') {
            $dentroPageFrame = $true
            $contadorEndWith = 1
            [void]$resultado.Add($linha)
            continue
        }

        if ($dentroPageFrame -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWith++
        }
        if ($dentroPageFrame -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWith--
            if ($contadorEndWith -le 0) {
                $dentroPageFrame = $false
            }
        }

        # Detectar .Page1.Caption = ... e injetar .Page1.Picture logo apos (se nao existir)
        if ($dentroPageFrame -and $linha -match '(?i)^(\s*)\.Page1\.Caption\s*=') {
            [void]$resultado.Add($linha)
            # Verificar se Page1.Picture ja existe nas proximas ~5 linhas
            $temPicture = $false
            for ($j = $i+1; $j -lt [Math]::Min($i+6, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)^\s*\.Page1\.Picture\s*=') {
                    $temPicture = $true
                    break
                }
            }
            if (-not $temPicture -and -not $page1PictureInserido) {
                $indent = $Matches[1]
                $novaLinha = "$indent.Page1.Picture   = gc_4c_CaminhoIcones + `"fundo_cad_1003.jpg`""
                [void]$resultado.Add($novaLinha)
                Add-Correcao -Tipo "PAGE-PICTURE-FRMCADASTRO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "injetado .Page1.Picture = fundo_cad_1003.jpg apos .Page1.Caption"
                $page1PictureInserido = $true
            }
            continue
        }

        if ($dentroPageFrame -and $linha -match '(?i)^(\s*)\.Page2\.Caption\s*=') {
            [void]$resultado.Add($linha)
            $temPicture = $false
            for ($j = $i+1; $j -lt [Math]::Min($i+6, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)^\s*\.Page2\.Picture\s*=') {
                    $temPicture = $true
                    break
                }
            }
            if (-not $temPicture -and -not $page2PictureInserido) {
                $indent = $Matches[1]
                $novaLinha = "$indent.Page2.Picture   = gc_4c_CaminhoIcones + `"fundo_cad_1003.jpg`""
                [void]$resultado.Add($novaLinha)
                Add-Correcao -Tipo "PAGE-PICTURE-FRMCADASTRO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "injetado .Page2.Picture = fundo_cad_1003.jpg apos .Page2.Caption"
                $page2PictureInserido = $true
            }
            continue
        }

        [void]$resultado.Add($linha)
    }

    return ,$resultado.ToArray()
}

function Corrigir-HeaderWidthTotal {
    param([string[]]$Linhas)

    # Detecta cnt_4c_Sombra ou cnt_4c_Cabecalho com .Width = THIS.Width - <N> ou .Width = <numero menor que 1000>
    # Normaliza para .Width = THIS.Width
    $resultado = @()
    $dentroHeader = $false
    $contadorEndWith = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Entrando em AddObject de cnt_4c_Sombra ou cnt_4c_Cabecalho
        if ($linha -match '(?i)AddObject\s*\(\s*"(cnt_4c_Sombra|cnt_4c_Cabecalho)"\s*,\s*"Container"\s*\)') {
            $dentroHeader = $true
            $contadorEndWith = 0
        }

        if ($dentroHeader -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWith++
        }
        if ($dentroHeader -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWith--
            if ($contadorEndWith -le 0) {
                $dentroHeader = $false
            }
        }

        # Caso 1: .Width = THIS.Width - <N>
        if ($dentroHeader -and $linha -match '(?i)^(\s*\.Width\s*=\s*)THIS\.Width\s*-\s*\d+\s*$') {
            $nova = $Matches[1] + 'THIS.Width'
            Add-Correcao -Tipo "HEADER-WIDTH-TOTAL" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cnt_4c_Sombra/Cabecalho.Width='THIS.Width - N' -> 'THIS.Width' (cobre faixa atras do cnt_4c_Saida)"
            $resultado += $nova
            continue
        }

        # Caso 2: .Width = <numero literal menor que 1000>
        if ($dentroHeader -and $linha -match '(?i)^(\s*\.Width\s*=\s*)(\d+)\s*$') {
            $indent = $Matches[1]
            $valor = [int]$Matches[2]
            if ($valor -lt 1000) {
                $nova = "$indent`THIS.Width"
                Add-Correcao -Tipo "HEADER-WIDTH-TOTAL" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cnt_4c_Sombra/Cabecalho.Width=$valor -> THIS.Width (cobre faixa atras do cnt_4c_Saida)"
                $resultado += $nova
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-MostrarErroParaMsgAviso {
    param([string[]]$Linhas)

    # Detecta MostrarErro(..msg..) / MsgErro(..msg..) cuja mensagem e' validacao de UI
    # (inclui mensagens concatenadas via CHR(225)/CHR(227)/CHR(231)/CHR(243) para acentos
    # â€” convencao do projeto). Substitui por MsgAviso(...).
    $resultado = @()

    # Heuristica POSITIVA: marcadores de validacao UI (literal OR CHR-encoded accents)
    $markersValidacao = @(
        '(?i)"\s*(Selecione|Informe|Escolha|Digite|Preencha|Nenhum)\b',
        '(?i)"\s*Valor\b',
        '(?i)"\s*Campo\b',
        '(?i)"\s*Inv[^"]*"',
        '(?i)"\s*inv[^"]*"',
        '(?i)"\s*obrigat[^"]*"',
        '(?i)"\s*J[^"]*cadastrad',
        '(?i)"\s*Aten[^"]*"',
        '(?i)"Inv"\s*\+\s*CHR\(225\)',
        '(?i)"inv"\s*\+\s*CHR\(225\)',
        '(?i)"obrigat"\s*\+\s*CHR\(243\)',
        '(?i)"Sele"\s*\+\s*CHR\(231\)',
        '(?i)"Aten"\s*\+\s*CHR\(231\)',
        '(?i)"n"\s*\+\s*CHR\(227\)\s*\+\s*"o\s+selec',
        '(?i)"n"\s*\+\s*CHR\(227\)\s*\+\s*"o\s+encontrad',
        '(?i)"C"\s*\+\s*CHR\(243\)\s*\+\s*"digo'
    )

    # Heuristica NEGATIVA: NAO trocar se for exception tecnica
    $markersErroTecnico = @(
        'loException\.Message',
        'CapturarErroSQL',
        '(?i)"Erro\s+ao\s+\w+:',
        '(?i)"Falha\s+ao',
        '(?i)"Connectivity\s+error'
    )

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Padrao amplo: captura EVERYTHING entre MostrarErro(/MsgErro( e o ) final da linha
        # (funciona para chamadas single-line incluindo concatenacao via CHR())
        $pattern = '(?i)(MostrarErro|MsgErro)\s*\((.*)\)'
        $m = [regex]::Match($linha, $pattern)
        if ($m.Success) {
            $fullArgs = $m.Groups[2].Value

            # Negativa tem prioridade: erro tecnico NAO vira MsgAviso
            $ehErroTecnico = $false
            foreach ($marker in $markersErroTecnico) {
                if ($linha -match $marker) { $ehErroTecnico = $true; break }
            }

            if (-not $ehErroTecnico) {
                $ehValidacao = $false
                foreach ($marker in $markersValidacao) {
                    if ($fullArgs -match $marker) { $ehValidacao = $true; break }
                }

                if ($ehValidacao) {
                    # Dropar segundo arg (titulo) se existir como ', "<literal>"' no final
                    $novaCall = $fullArgs
                    if ($novaCall -match '^(.+?),\s*"[^"]*"\s*$') {
                        $novaCall = $Matches[1]
                    }
                    $novaLinha = $linha -replace '(?i)(MostrarErro|MsgErro)\s*\(.*\)', "MsgAviso($novaCall)"
                    Add-Correcao -Tipo "MOSTRARERRO-MSGAVISO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "validacao UI deve usar MsgAviso (heuristica CHR-aware)"
                    $resultado += $novaLinha
                    continue
                }
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-GridColumnCountAntesRecordSource {
    param([string[]]$Linhas)

    # Detecta: <grid>.RecordSource = "cursor_..." sem <grid>.ColumnCount = N
    # na linha imediatamente anterior. Injeta ColumnCount com base no numero
    # de .ColumnN.ControlSource distintos nas proximas ~15 linhas.
    # Evita que Grid auto-expanda para TODAS as colunas do cursor.

    $resultado = New-Object System.Collections.ArrayList

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            [void]$resultado.Add($linha)
            continue
        }

        # Detectar: <ref>.RecordSource = "cursor_..."
        if ($linha -match '(?i)^(\s*)([a-zA-Z_][\w\.]*)\.RecordSource\s*=\s*"cursor_\w+"\s*$') {
            $indent = $Matches[1]
            $gridRef = $Matches[2]

            # Guard Erro144: NUNCA injetar ColumnCount dentro de metodo Carregar*
            # (ColumnCount em Carregar* destroi controles AddObject — Pattern #183)
            $inCarregar = $false
            for ($k = $i - 1; $k -ge [Math]::Max(0, $i - 60); $k--) {
                if ($Linhas[$k] -match '(?i)^\s*(PROCEDURE|FUNCTION)\s+Carregar\w+') {
                    $inCarregar = $true
                    break
                }
                if ($Linhas[$k] -match '(?i)^\s*(ENDPROC|ENDFUNC)\s*$') { break }
            }
            if ($inCarregar) {
                [void]$resultado.Add($linha)
                continue
            }

            # Ja tem .ColumnCount = N nas ultimas 3 linhas?
            $temColumnCount = $false
            for ($k = [Math]::Max(0, $i - 3); $k -lt $i; $k++) {
                $linhaAnterior = $Linhas[$k]
                if ($linhaAnterior -match "(?i)^\s*$([regex]::Escape($gridRef))\.ColumnCount\s*=\s*\d+\s*$") {
                    $temColumnCount = $true
                    break
                }
                # Tambem pular se ha comentario "NAO reatribuir ColumnCount" (Erro144 guard)
                if ($linhaAnterior -match '(?i)NAO reatribuir ColumnCount') {
                    $temColumnCount = $true
                    break
                }
            }

            if (-not $temColumnCount) {
                # Contar .ColumnN.ControlSource distintos nas proximas 15 linhas
                $colunasDistintas = @{}
                for ($j = $i+1; $j -lt [Math]::Min($i+16, $Linhas.Count); $j++) {
                    $lj = $Linhas[$j]
                    if ($lj -match "(?i)^\s*$([regex]::Escape($gridRef))\.Column(\d+)\.ControlSource\s*=") {
                        $colunasDistintas[[int]$Matches[1]] = $true
                    }
                }
                $totalColunas = $colunasDistintas.Count
                if ($totalColunas -lt 1) { $totalColunas = 3 }  # fallback

                $novaLinha = "$indent$gridRef.ColumnCount = $totalColunas"
                [void]$resultado.Add($novaLinha)
                Add-Correcao -Tipo "GRID-COLUMNCOUNT-ANTES-RECORDSOURCE" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Injetado $gridRef.ColumnCount = $totalColunas antes de RecordSource (evita auto-bind de colunas extras do cursor)"
            }
        }

        [void]$resultado.Add($linha)
    }

    return ,$resultado.ToArray()
}

function Corrigir-LocPaginaPictureAusente {
    param([string[]]$Linhas, [string]$Arquivo)

    # So aplica em forms frmcadastro (pasta cadastros\)
    if ($Arquivo -notmatch '(?i)\\forms\\cadastros\\') {
        return $Linhas
    }

    $resultado = New-Object System.Collections.ArrayList
    $dentroMetodo = $false
    $aguardandoLocOPagina = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            [void]$resultado.Add($linha)
            continue
        }

        # Detectar entrada em PROCEDURE ConfigurarPagina*
        if ($linha -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+ConfigurarPagina\w*\s*\(') {
            $dentroMetodo = $true
            $aguardandoLocOPagina = $true
            [void]$resultado.Add($linha)
            continue
        }

        # Saindo do metodo (ENDPROC)
        if ($dentroMetodo -and $linha -match '(?i)^\s*ENDPROC\b') {
            $dentroMetodo = $false
            $aguardandoLocOPagina = $false
            [void]$resultado.Add($linha)
            continue
        }

        if ($dentroMetodo -and $aguardandoLocOPagina) {
            # Detectar: loc_oPagina = THIS.pgf_4c_Paginas.Page[12]
            if ($linha -match '(?i)^(\s*)loc_oPagina\s*=\s*THIS\.pgf_4c_Paginas\.Page\d') {
                $indent = $Matches[1]
                [void]$resultado.Add($linha)

                # Verificar se ja existe loc_oPagina.Picture nas proximas ~15 linhas
                $temPicture = $false
                for ($j = $i+1; $j -lt [Math]::Min($i+15, $Linhas.Count); $j++) {
                    $lj = $Linhas[$j]
                    if ($lj -match '(?i)^\s*loc_oPagina\.Picture\s*=') {
                        $temPicture = $true
                        break
                    }
                    if ($lj -match '(?i)AddObject\s*\(') {
                        break
                    }
                    if ($lj -match '(?i)^\s*ENDPROC\b') {
                        break
                    }
                }

                if (-not $temPicture) {
                    # Por seguranca, usa gc_4c_CaminhoIcones (global, sempre disponivel)
                    $refVar = 'gc_4c_CaminhoIcones'
                    [void]$resultado.Add('')
                    [void]$resultado.Add($indent + '*-- Fundo padrao do framework frmcadastro (sem isso a pagina fica branca)')
                    [void]$resultado.Add($indent + 'loc_oPagina.Picture = ' + $refVar + ' + "fundo_cad_1003.jpg"')
                    Add-Correcao -Tipo "LOC-OPAGINA-PICTURE" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Injetado loc_oPagina.Picture = fundo_cad_1003.jpg em ConfigurarPagina* (sem isso a pagina fica branca)"
                }

                $aguardandoLocOPagina = $false
                continue
            }
        }

        [void]$resultado.Add($linha)
    }

    return ,$resultado.ToArray()
}

function Corrigir-CntSaidaEncerrarCanonico {
    param([string[]]$Linhas)

    # Normaliza cnt_4c_Saida (Left=917, Width=90) e cmd_4c_Encerrar dentro dele
    # (Width=75, Height=75) para padrao canonico FormCor.
    # Reforca lesson #86 â€” task018/019/020 repetiram os valores errados mesmo
    # com regra nos prompts, entao auto-fix garante consistencia.

    $resultado = @()
    $dentroCntSaida = $false
    $dentroEncerrar = $false
    $contadorEndWithSaida = 0
    $contadorEndWithEncerrar = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar entrada em AddObject("cnt_4c_Saida", "Container")
        if ($linha -match '(?i)AddObject\s*\(\s*"cnt_4c_Saida"\s*,\s*"Container"\s*\)') {
            $dentroCntSaida = $true
            $contadorEndWithSaida = 0
            $resultado += $linha
            continue
        }

        # Detectar entrada em AddObject("cmd_4c_Encerrar", "CommandButton")
        # (pode estar dentro do escopo do cnt_4c_Saida OU em outro container)
        if ($linha -match '(?i)AddObject\s*\(\s*"cmd_4c_Encerrar"\s*,\s*"CommandButton"\s*\)') {
            $dentroEncerrar = $true
            $contadorEndWithEncerrar = 0
            $resultado += $linha
            continue
        }

        # Tracking WITH/ENDWITH para cnt_4c_Saida
        if ($dentroCntSaida -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWithSaida++
        }
        if ($dentroCntSaida -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWithSaida--
            if ($contadorEndWithSaida -le 0) {
                $dentroCntSaida = $false
            }
        }

        # Tracking WITH/ENDWITH para cmd_4c_Encerrar
        if ($dentroEncerrar -and $linha -match '(?i)^\s*WITH\b') {
            $contadorEndWithEncerrar++
        }
        if ($dentroEncerrar -and $linha -match '(?i)^\s*ENDWITH\b') {
            $contadorEndWithEncerrar--
            if ($contadorEndWithEncerrar -le 0) {
                $dentroEncerrar = $false
            }
        }

        # Dentro do WITH cnt_4c_Saida: normalizar .Left = N e .Width = N
        # ATENCAO: exclui o WITH ANINHADO do cmd_4c_Encerrar. Sem o guard
        # `-not $dentroEncerrar`, as regras do container caem sobre as
        # propriedades do BOTAO (que fica dentro do escopo do container) e,
        # como este bloco roda ANTES do bloco do Encerrar e usa `continue`,
        # o botao recebia Left=917/Width=90 em vez de Left=5/Width=75.
        # Efeito observado no sweep 2026-09-08: `.Width` do botao oscilava
        # 75 -> 90 (aqui) e 90 -> 75 (bloco do Encerrar) a cada execucao,
        # conforme o valor de partida; o `.Left` ia para 917 e so voltava a 5
        # porque o Pattern #182 corrige depois. CLAUDE.md #10 fixa
        # cnt_4c_Saida = Left 917 / Width 90 e cmd_4c_Encerrar = Left 5 / 75x75.
        if ($dentroCntSaida -and -not $dentroEncerrar) {
            # .Left = <expressao qualquer> -> 917
            if ($linha -match '(?i)^(\s*\.Left\s*=\s*).+$') {
                $indent = $Matches[1]
                $restoLinha = $linha.Substring($indent.Length).TrimEnd()
                # Se ja eh 917, nao mexer
                if ($restoLinha -ne '917') {
                    $novaLinha = $indent + '917'
                    Add-Correcao -Tipo "CNT-SAIDA-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cnt_4c_Saida.Left normalizado para 917 (padrao FormCor)"
                    $resultado += $novaLinha
                    continue
                }
            }
            # .Width = N -> 90 (se != 90)
            if ($linha -match '(?i)^(\s*\.Width\s*=\s*)(\d+)\s*$') {
                $indent = $Matches[1]
                $valor = [int]$Matches[2]
                if ($valor -ne 90) {
                    $novaLinha = "${indent}90"
                    Add-Correcao -Tipo "CNT-SAIDA-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cnt_4c_Saida.Width=$valor -> 90 (padrao FormCor)"
                    $resultado += $novaLinha
                    continue
                }
            }
        }

        # Dentro do WITH cmd_4c_Encerrar: normalizar .Width e .Height
        if ($dentroEncerrar) {
            # .Width = N -> 75 (se != 75)
            if ($linha -match '(?i)^(\s*\.Width\s*=\s*)(\d+)\s*$') {
                $indent = $Matches[1]
                $valor = [int]$Matches[2]
                if ($valor -ne 75) {
                    $novaLinha = "${indent}75"
                    Add-Correcao -Tipo "ENCERRAR-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cmd_4c_Encerrar.Width=$valor -> 75 (padrao FormCor)"
                    $resultado += $novaLinha
                    continue
                }
            }
            # .Height = N -> 75 (se != 75)
            if ($linha -match '(?i)^(\s*\.Height\s*=\s*)(\d+)\s*$') {
                $indent = $Matches[1]
                $valor = [int]$Matches[2]
                if ($valor -ne 75) {
                    $novaLinha = "${indent}75"
                    Add-Correcao -Tipo "ENCERRAR-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "cmd_4c_Encerrar.Height=$valor -> 75 (padrao FormCor)"
                    $resultado += $novaLinha
                    continue
                }
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #87: .Width = THIS.Width - 60/-65 em Page container deixa faixa visivel
# =============================================================================
# task018/019/021 geraram containers-base da Page com Width=THIS.Width-60
# para "evitar sobrepor cnt_4c_Saida", mas o container de saida eh flutuante
# sobre a Page (BackStyle=0) entao a subtracao so deixa uma faixa clara
# expondo o fundo do form. Padrao canonico: Width=THIS.Width (ocupa toda).
function Corrigir-PageWidthStripMinus60 {
    param([string[]]$Linhas)

    # Safety: so aplica em forms CRUD (tem cnt_4c_Saida ou herda de FormBase)
    $conteudo = $Linhas -join "`n"
    $ehCRUD = ($conteudo -match '(?i)cnt_4c_Saida|AS\s+FormBase')
    if (-not $ehCRUD) { return $Linhas }

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # .Width = THIS.Width - <N> onde N in {60,65,70}
        if ($linha -match '(?i)^(\s*\.Width\s*=\s*)THIS\.Width\s*-\s*(\d+)\s*$') {
            $indent = $Matches[1]
            $subtracao = [int]$Matches[2]
            if ($subtracao -ge 50 -and $subtracao -le 80) {
                $nova = "${indent}THIS.Width"
                Add-Correcao -Tipo "PAGE-WIDTH-STRIP" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao ".Width = THIS.Width - $subtracao -> THIS.Width (container flutuante de saida nao precisa deduzir largura; deixava faixa clara exposta)"
                $resultado += $nova
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #88: Botoes de saida genericos (Sair/Fechar/Cancelar/X) -> Encerrar canonico
# =============================================================================
# Complementa Corrigir-CntSaidaEncerrarCanonico (que so trata cnt_4c_Saida exato).
# Detecta CommandButton cujo nome sugere saida (cmd_4c_Sair/Fechar/Cancelar/X) em
# form CRUD e normaliza para Caption="Encerrar", Width=75, Height=75. Mantem nome
# do objeto (pois outros pontos do form podem referenciar o nome original).
function Corrigir-BotaoSaidaCanonico {
    param([string[]]$Linhas, [string]$Arquivo = "")

    # SAFETY GUARD (2026-07-02): pattern eh CRUD-canonico. NAO aplicar em classes
    # utilitarias (FormBuscaAuxiliar tem cmd_4c_Cancelar como Cancelar, W=64, nao Encerrar W=75).
    if ($Arquivo -match '(?i)\\classes\\') {
        return $Linhas
    }

    # Safety: so aplica em forms CRUD
    $conteudo = $Linhas -join "`n"
    $ehCRUD = ($conteudo -match '(?i)cnt_4c_Saida|AS\s+FormBase|frmcadastro')
    if (-not $ehCRUD) { return $Linhas }

    $resultado = @()
    $dentroBotaoSaida = $false
    $contadorWith = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar AddObject("cmd_4c_<Sair|Fechar|Cancelar|X>", "CommandButton")
        # (cmd_4c_Encerrar ja eh tratado em Corrigir-CntSaidaEncerrarCanonico)
        if ($linha -match '(?i)AddObject\s*\(\s*"(cmd_4c_(?:Sair|Fechar|Cancelar|X|Saida))"\s*,\s*"CommandButton"\s*\)') {
            $dentroBotaoSaida = $true
            $contadorWith = 0
            $resultado += $linha
            continue
        }

        if ($dentroBotaoSaida) {
            if ($linha -match '(?i)^\s*WITH\b')    { $contadorWith++ }
            if ($linha -match '(?i)^\s*ENDWITH\b') { $contadorWith--; if ($contadorWith -le 0) { $dentroBotaoSaida = $false } }

            # .Caption = "X"/"Sair"/"Fechar"/"Cancelar" -> "Encerrar"
            if ($linha -match '(?i)^(\s*\.Caption\s*=\s*)"(X|Sair|Fechar|Cancelar)"\s*$') {
                $indent = $Matches[1]
                $capOrig = $Matches[2]
                $nova = "${indent}""Encerrar"""
                Add-Correcao -Tipo "BOTAO-SAIDA-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Caption=""$capOrig"" -> ""Encerrar"" (padrao canonico CRUD)"
                $resultado += $nova
                continue
            }
            # .Width = N -> 75
            if ($linha -match '(?i)^(\s*\.Width\s*=\s*)(\d+)\s*$') {
                $indent = $Matches[1]
                $valor = [int]$Matches[2]
                if ($valor -ne 75) {
                    Add-Correcao -Tipo "BOTAO-SAIDA-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Botao de saida Width=$valor -> 75"
                    $resultado += "${indent}75"
                    continue
                }
            }
            # .Height = N -> 75
            if ($linha -match '(?i)^(\s*\.Height\s*=\s*)(\d+)\s*$') {
                $indent = $Matches[1]
                $valor = [int]$Matches[2]
                if ($valor -ne 75) {
                    Add-Correcao -Tipo "BOTAO-SAIDA-CANONICO" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Botao de saida Height=$valor -> 75"
                    $resultado += "${indent}75"
                    continue
                }
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #90: MostrarAviso(...) NAO EXISTE -> MsgAviso(...)
# =============================================================================
# Gerador inventou MostrarAviso por analogia com MostrarErro (que existe em
# FormErro.prg). Mas MostrarAviso nao existe em lugar nenhum do projeto.
# Funcao correta para validacao de UI: MsgAviso(...) (messages.prg).
# Runtime error: "File 'mostraraviso.prg' does not exist" (VFP9 procura .prg
# externo quando nome nao eh encontrado).
# Substituicao direta (sem heuristica) porque MostrarAviso NUNCA eh valido.
function Corrigir-MostrarAvisoInexistente {
    param([string[]]$Linhas)

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        if ($linha -match '(?i)\bMostrarAviso\s*\(') {
            $nova = $linha -replace '(?i)\bMostrarAviso\s*\(', 'MsgAviso('
            Add-Correcao -Tipo "MOSTRARAVISO-INEXISTENTE" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "MostrarAviso(...) -> MsgAviso(...). Funcao MostrarAviso NAO existe (gerador inventou por analogia com MostrarErro)."
            $resultado += $nova
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #219: TABLEREVERT sem guard de buffering (Erro 1586)
# =============================================================================
# TABLEREVERT()/TABLEUPDATE() EXIGEM buffering ligado. Medido no VFP9
# (2026-10-20):
#
#   CREATE CURSOR x (a C(3))               -> CURSORGETPROP("Buffering") = 1
#   SELECT * FROM y INTO CURSOR x READWRITE -> CURSORGETPROP("Buffering") = 1
#   TABLEREVERT(.T., "x")  com Buffering=1 -> ERRO 1586
#         "Function requires row or table buffering mode."
#   USE IN x               com Buffering=5 e alteracoes PENDENTES -> OK
#
# Ou seja: TABLEREVERT antes de USE IN nunca foi necessario, e no caso comum
# (cursor sem buffering) ele ERRA. Dentro de TRY o erro vira MsgErro e aborta o
# metodo; fora de TRY congela o VFP num Program Error que ninguem ve.
#
# Este pattern eh RETROATIVO: envolve qualquer TABLEREVERT cru em
# IF CURSORGETPROP("Buffering", <alias>) > 1 ... ENDIF, preservando a semantica
# (com buffering real ele continua revertendo; sem buffering nao ha o que
# reverter). Auto-fix seguro: nao depende de dump do legado nem de julgamento.
# Origem: Erro230 (FormDup/DupBO - a tela de Series de Duplicatas nao abria).
function Corrigir-TableRevertSemBuffering {
    param([string[]]$Linhas, [string]$Arquivo = '')

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Comentario: nao mexe
        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # TABLEREVERT(<escopo>, <alias>) sozinho na linha.
        # O alias pode ser literal ("cursor_4c_X") ou variavel (par_cCursor).
        if ($linha -match '(?i)^(\s*)=?\s*TABLEREVERT\s*\(\s*[^,()]+\s*,\s*("(?:[^"]+)"|[A-Za-z_]\w*)\s*\)\s*$') {
            $indent = $Matches[1]
            $alias  = $Matches[2]
            $chamada = $linha.Trim()

            # Ja guardado? A linha anterior nao-vazia tem de ser o IF do buffering
            # DESTE alias (guard de outro alias nao protege).
            $jaGuardado = $false
            for ($j = $i - 1; $j -ge 0; $j--) {
                if ([string]::IsNullOrWhiteSpace($Linhas[$j])) { continue }
                if ($Linhas[$j] -match '(?i)IF\s+CURSORGETPROP\s*\(\s*"Buffering"\s*,\s*("(?:[^"]+)"|[A-Za-z_]\w*)\s*\)\s*>\s*1') {
                    if ($Matches[1] -eq $alias) { $jaGuardado = $true }
                }
                break
            }

            if (-not $jaGuardado) {
                $resultado += "${indent}IF CURSORGETPROP(`"Buffering`", $alias) > 1"
                $resultado += "${indent}    $chamada"
                $resultado += "${indent}ENDIF"
                Add-Correcao -Tipo "TABLEREVERT-SEM-BUFFERING" -Linha ($i+1) -Original $chamada -Corrigido "IF CURSORGETPROP(`"Buffering`", $alias) > 1 / $chamada / ENDIF" -Descricao "TABLEREVERT em alias sem buffering dispara Erro 1586 'Function requires row or table buffering mode.' - envolvido em guard de CURSORGETPROP (regra #52)."
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #91: SQLEXEC em cursor existente sem fechar antes (uncommitted changes)
# =============================================================================
# Em BO.Buscar / BO.CarregarPorCodigo, se SQLEXEC usa alias de cursor que o
# form ja criou como placeholder do grid (cursor_4c_Dados, cursor_4c_Lista),
# VFP9 falha com "Table buffer for alias X contains uncommitted changes" porque
# o cursor anterior pode ter edicoes pendentes via grid.
# Fix: injetar USED()+TABLEREVERT (guardado por buffering)+USE IN antes do SQLEXEC.
#
# ATENCAO (Erro230, 2026-10-20): ate esta data o pattern injetava TABLEREVERT
# CRU, sem guard de buffering. Medido no VFP9: cursor de CREATE CURSOR e de
# SELECT ... INTO CURSOR READWRITE nasce com Buffering = 1, e ali TABLEREVERT
# NAO eh no-op - dispara "Error 1586: Function requires row or table buffering
# mode.". Como o form cria o placeholder do grid com CREATE CURSOR antes de
# CarregarLista, o guard injetado quebrava a ABERTURA da tela (FormDup).
# Medido tambem: USE IN fecha alias com buffering 5 e alteracoes PENDENTES sem
# erro nenhum - ou seja o TABLEREVERT antes do USE IN nunca foi necessario.
# Mantido so sob guard de buffering para o caso de alias vindo de AddCursor.
function Corrigir-SQLExecCursorGuard {
    param([string[]]$Linhas)

    # So aplica em BOs (tem FUNCTION Buscar OU FUNCTION CarregarPorCodigo)
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)FUNCTION\s+(Buscar|CarregarPorCodigo)\b') {
        return $Linhas
    }

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Detectar SQLEXEC(..., <sql>, "<cursor_4c_Xxx>")
        if ($linha -match '(?i)SQLEXEC\s*\([^,]+,[^,]+,\s*"(cursor_4c_\w+)"\s*\)') {
            $cursorNome = $Matches[1]

            # Verificar se nas linhas anteriores (ate 10) ja existe guard para este cursor
            $temGuard = $false
            for ($j = [Math]::Max(0, $i - 10); $j -lt $i; $j++) {
                if ($Linhas[$j] -match "(?i)USED\s*\(\s*`"$cursorNome`"\s*\)" -and $Linhas[$j+1] -match "(?i)TABLEREVERT|USE\s+IN") {
                    $temGuard = $true
                    break
                }
                if ($Linhas[$j] -match "(?i)USE\s+IN\s+$cursorNome\b") {
                    $temGuard = $true
                    break
                }
            }

            if (-not $temGuard) {
                # Detectar indentacao da linha do SQLEXEC
                $indent = ''
                if ($linha -match '^(\s*)') { $indent = $Matches[1] }

                # Injetar guard antes
                $resultado += "${indent}*-- Fechar cursor anterior se existir (evita `"Table buffer contains uncommitted changes`")"
                $resultado += "${indent}IF USED(`"$cursorNome`")"
                $resultado += "${indent}    IF CURSORGETPROP(`"Buffering`", `"$cursorNome`") > 1"
                $resultado += "${indent}        TABLEREVERT(.T., `"$cursorNome`")"
                $resultado += "${indent}    ENDIF"
                $resultado += "${indent}    USE IN $cursorNome"
                $resultado += "${indent}ENDIF"
                $resultado += ""
                Add-Correcao -Tipo "SQLEXEC-CURSOR-GUARD" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Injetado guard USED/TABLEREVERT(sob Buffering>1)/USE IN antes de SQLEXEC em '$cursorNome' (evita `"Table buffer contains uncommitted changes`" quando form usa o cursor como RecordSource do grid)."
            }

            $resultado += $linha
            continue
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PemstatusCursorParaType {
    param([string[]]$Linhas)

    # Detecta PEMSTATUS com alias de cursor (heuristica):
    # 1. PEMSTATUS((<var>), "<campo>", 5)  -- forma com parenteses extras (typica em CarregarDoCursor)
    # 2. PEMSTATUS(<var>, "<campo>", 5)    -- forma sem parenteses, onde <var> comeca com par_c/loc_cAlias/etc. (nome sugestivo de cursor)
    # Troca por: TYPE(<var> + ".<campo>") != "U"
    # Falso positivo evitado: se <var> eh "THIS.<obj>" ou similar, nao troca.

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        # Forma 1: PEMSTATUS((<var>), "<campo>", 5) -- parenteses extras = forte indicacao de cursor alias
        $patternForma1 = '(?i)PEMSTATUS\s*\(\s*\(\s*([a-zA-Z_][\w]*)\s*\)\s*,\s*"([^"]+)"\s*,\s*5\s*\)'
        if ($linha -match $patternForma1) {
            $novaLinha = [regex]::Replace($linha, $patternForma1, {
                param($m)
                "TYPE(" + $m.Groups[1].Value + " + `".$($m.Groups[2].Value)`") != `"U`""
            })
            if ($novaLinha -ne $linha) {
                Add-Correcao -Tipo "PEMSTATUS-CURSOR-PARA-TYPE" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "PEMSTATUS((alias), 'campo', 5) -> TYPE(alias + '.campo') != 'U' (PEMSTATUS nao aceita cursor)"
                $resultado += $novaLinha
                continue
            }
        }

        # Forma 2: PEMSTATUS(<var>, "<campo>", 5) onde <var> eh nome sugestivo de cursor
        # Heuristica: var comeca com par_c, ou contem Alias/alias/Cursor/cursor
        $patternForma2 = '(?i)PEMSTATUS\s*\(\s*([a-zA-Z_][\w]*)\s*,\s*"([^"]+)"\s*,\s*5\s*\)'
        $m2 = [regex]::Match($linha, $patternForma2)
        if ($m2.Success) {
            $varNome = $m2.Groups[1].Value
            # Exclui THIS e formas obj.prop (ja tratado por nao match)
            $ehCursor = $false
            if ($varNome -match '(?i)^par_c[A-Z]') { $ehCursor = $true }
            if ($varNome -match '(?i)(Alias|alias|Cursor|cursor)') { $ehCursor = $true }

            if ($ehCursor) {
                $novaLinha = $linha -replace $patternForma2, "TYPE($($m2.Groups[1].Value) + `".$($m2.Groups[2].Value)`") != `"U`""
                Add-Correcao -Tipo "PEMSTATUS-CURSOR-PARA-TYPE" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "PEMSTATUS($varNome, 'campo', 5) onde $varNome sugere cursor -> TYPE(...)"
                $resultado += $novaLinha
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-CntSombraGrayColor {
    <#
    .SYNOPSIS
    Atualiza BackColor de cnt_4c_Cabecalho/cnt_4c_Sombra de RGB(53,53,53) para RGB(100,100,100)

    .DESCRIPTION
    O cntSombra do framework.vcx (cabecalho cinza dos forms CRUD/REPORT/OPERACIONAL)
    tem `BackColor=RGB(100,100,100)` (cinza medio). Migracoes geravam RGB(53,53,53)
    (quase preto) por engano. Esta correcao detecta a cor errada dentro de WITH/AddObject
    de cnt_4c_Cabecalho ou cnt_4c_Sombra e substitui pela correta.

    SCOPE LIMITADO: so substitui se a linha estiver em uma janela de +/-10 linhas
    em torno de uma referencia a "cnt_4c_Cabecalho" ou "cnt_4c_Sombra" (para evitar
    afetar outros containers que possam ter cor diferente intencional).

    Bug observado system-wide em 2026-05-15.
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $janela = 10

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        if ($linha -match '\.BackColor\s*=\s*RGB\(\s*53\s*,\s*53\s*,\s*53\s*\)') {
            $temContextoSombra = $false
            $iniBusca = [Math]::Max(0, $i - $janela)
            $fimBusca = [Math]::Min($Linhas.Count - 1, $i + $janela)
            for ($j = $iniBusca; $j -le $fimBusca; $j++) {
                if ($Linhas[$j] -match 'cnt_4c_(Cabecalho|Sombra)') {
                    $temContextoSombra = $true
                    break
                }
            }

            if ($temContextoSombra) {
                $linha = $linha -replace 'RGB\(\s*53\s*,\s*53\s*,\s*53\s*\)', 'RGB(100, 100, 100)'
                Add-Correcao -Tipo "CNT-SOMBRA-GRAY-COLOR" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "cnt_4c_Cabecalho/Sombra BackColor RGB(53,53,53) (errado/quase-preto) -> RGB(100,100,100) (cinza medio do framework cntSombra)"
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-PicturePositionReport {
    <#
    .SYNOPSIS
    Botoes de relatorio com PicturePosition=1 (icon-LEFT) -> 13 (icon-ABOVE)

    .DESCRIPTION
    Em forms REPORT (frmrelatorio), os 4 botoes do CommandGroup btnReport
    (Visualizar/Imprimir/DocExcel/Sair) devem ter PicturePosition=13
    (icone acima do caption, centralizado). Migracoes geram .PicturePosition=1
    porque esse e o valor no SCX legado, mas em VFP9 isso significa
    icon-LEFT-of-text, causando captions truncadas quando Width<75.

    Detecta: linha com `.PicturePosition = 1` IMEDIATAMENTE precedida ou seguida
    por outra linha que contenha `gc_4c_CaminhoIcones + "relatorio_*` ou
    `gc_4c_CaminhoIcones + "geral_email` (icones de report buttons).

    SCOPE LIMITADO para evitar falsos positivos: so substitui se houver
    evidencia explicita de botao de relatorio (Picture com prefixo relatorio_).
    Bug observado em task023/SIGREVIS + task024/sigrevto (2026-05-15).
    #>
    param([string[]]$Linhas)

    $resultado = @()
    $janela = 4   # buscar Picture em +/- 4 linhas em torno do PicturePosition

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $linhaOriginal = $linha

        if ($linha -match '^(\s*)\.PicturePosition\s*=\s*1\s*(\&\&.*)?$') {
            $indent = $matches[1]

            # Buscar Picture de relatorio em janela
            $temIconReport = $false
            $iniBusca = [Math]::Max(0, $i - $janela)
            $fimBusca = [Math]::Min($Linhas.Count - 1, $i + $janela)
            for ($j = $iniBusca; $j -le $fimBusca; $j++) {
                if ($Linhas[$j] -match '\.Picture\s*=\s*gc_4c_CaminhoIcones\s*\+\s*"(relatorio_|geral_email)') {
                    $temIconReport = $true
                    break
                }
            }

            if ($temIconReport) {
                $linha = "$indent.PicturePosition = 13"
                Add-Correcao -Tipo "PICTUREPOSITION-REPORT" -Linha ($i + 1) -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() -Descricao "PicturePosition=1 (icon-LEFT) em botao de relatorio -> 13 (icon-ABOVE)"
            }
        }

        $resultado += $linha
    }

    return $resultado
}

function Corrigir-LookupKeyPressExpand {
    param([string[]]$Linhas)

    # Fase 1: identificar PROCEDUREs que criam FormBuscaAuxiliar OU chamam AbrirLookup*
    # (sao os handlers de lookup onde = 115 precisa ser expandido)
    $procLookup = @{}
    $procAtual = $null
    $linhaProcAtual = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)^\s*PROCEDURE\s+(\w+)') {
            $procAtual = $Matches[1]
            $linhaProcAtual = $i
        }
        if ($procAtual -and $l -match '(?i)^\s*ENDPROC\b') {
            $procAtual = $null
        }
        if ($procAtual -and ($l -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"' -or $l -match '(?i)THIS\.AbrirLookup\w+\s*\(')) {
            $procLookup[$procAtual] = $true
        }
    }

    if ($procLookup.Count -eq 0) { return $Linhas }

    # Fase 2: para cada proc de lookup, expandir `IF par_nKeyCode = 115` em `IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115`
    $resultado = @()
    $procAtual = $null
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*(\*|&&)') {
            $resultado += $linha
            continue
        }

        if ($linha -match '(?i)^\s*PROCEDURE\s+(\w+)') {
            $procAtual = $Matches[1]
        }
        if ($linha -match '(?i)^\s*ENDPROC\b') {
            $procAtual = $null
        }

        # Dentro de um handler de lookup: expandir "IF par_nKeyCode = 115"
        if ($procAtual -and $procLookup.ContainsKey($procAtual)) {
            if ($linha -match '^(\s*)IF\s+par_nKeyCode\s*=\s*115\s*$') {
                $indent = $Matches[1]
                $novaLinha = $indent + 'IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115'
                Add-Correcao -Tipo "LOOKUP-KEYPRESS-EXPAND" -Linha ($i+1) -Original "(auto-fix)" -Corrigido "(auto-fix)" -Descricao "Handler de lookup $procAtual expandido para ENTER(13)/TAB(9)/F4(115)"
                $resultado += $novaLinha
                continue
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #95: Forms com DataSession=2 precisam que Init() chame DODEFAULT()
# para herdar SET DATE TO BRITISH / SET CENTURY ON do FormBase.Init().
# Sem DODEFAULT(), datasession privada mantem defaults VFP (AMERICAN/CENTURY OFF)
# e datas exibem como "05/25/26" em vez de "25/05/2026".
# =============================================================================
function Corrigir-InitFormSemDodefault {
    <#
    .SYNOPSIS
    Detecta forms (DEFINE CLASS ... AS FormBase) com DataSession=2 e PROCEDURE Init()
    que NAO chama DODEFAULT() - insere DODEFAULT() no inicio do corpo.
    #>
    param([string[]]$Linhas)

    # Fase 1: detectar se este arquivo eh um form que herda de FormBase E tem DataSession=2
    $herdaFormBase = $false
    $temDataSession2 = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)^\s*DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase\b') {
            $herdaFormBase = $true
        }
        if ($l -match '(?i)^\s*DataSession\s*=\s*2\b') {
            $temDataSession2 = $true
        }
    }

    if (-not ($herdaFormBase -and $temDataSession2)) {
        return $Linhas
    }

    # Fase 2: localizar PROCEDURE Init() e verificar se tem DODEFAULT()
    $linhaProcInit = -1
    $linhaEndprocInit = -1
    $dentroInit = $false
    $temDodefault = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]

        # Detecta PROCEDURE Init (com ou sem parenteses)
        if (-not $dentroInit -and $l -match '(?i)^\s*PROCEDURE\s+Init\s*\(?\s*\)?\s*$') {
            $dentroInit = $true
            $linhaProcInit = $i
            continue
        }

        if ($dentroInit) {
            # Verifica chamada a DODEFAULT (com ou sem parenteses, com ou sem RETURN)
            if ($l -match '(?i)\bDODEFAULT\s*\(?\s*\)?') {
                $temDodefault = $true
            }

            if ($l -match '(?i)^\s*ENDPROC\b') {
                $linhaEndprocInit = $i
                break
            }
        }
    }

    # Se nao existe Init() ou ja tem DODEFAULT(), nao precisa corrigir
    if ($linhaProcInit -lt 0 -or $temDodefault) {
        return $Linhas
    }

    # Fase 3: inserir DODEFAULT() logo apos a linha PROCEDURE Init()
    # Detecta indentacao usando proxima linha nao-vazia dentro do Init
    $indent = "        "
    for ($j = $linhaProcInit + 1; $j -lt $linhaEndprocInit; $j++) {
        if ($Linhas[$j] -match '^(\s+)\S') {
            $indent = $Matches[1]
            break
        }
    }

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $resultado += $Linhas[$i]
        if ($i -eq $linhaProcInit) {
            $resultado += "${indent}DODEFAULT()  && Garante SET DATE TO BRITISH/SET CENTURY ON do FormBase em datasession privada"
            Add-Correcao -Tipo "INIT_SEM_DODEFAULT" -Linha ($linhaProcInit + 2) -Original "PROCEDURE Init() sem DODEFAULT()" -Corrigido "DODEFAULT() adicionado" -Descricao "Form com DataSession=2 sem DODEFAULT() em Init() - SET DATE/CENTURY do FormBase nao seria herdado, datas exibem como MM/DD/YY (Pattern #95)"
        }
    }

    return $resultado
}

# =============================================================================
# Pattern #96: Substitui Picture com nomes de arquivo inexistentes em vbmp/
# pelos icones canonicos de forms REPORT. Tambem padroniza gc_4c_Icones ->
# gc_4c_CaminhoIcones. Bug observado em Formsigatcrp.prg (2026-06-25).
# =============================================================================
function Corrigir-PictureReportIconesInexistentes {
    param([string[]]$Linhas)

    $substituicoes = [ordered]@{
        'geral_visualizar_60\.jpg' = 'relatorio_video_26.jpg'
        'geral_imprimir_60\.jpg'   = 'relatorio_impressora_26.jpg'
        # 'geral_excel_60.jpg' FOI REMOVIDO desta tabela em 2026-10-18: o arquivo
        # EXISTE em vbmp\ (conferidos os 12 nomes da tabela um a um - 11 ausentes,
        # ESTE o unico presente). A entrada trocava um icone VALIDO, transcrito do
        # SCX legado, por um envelope - mudanca de UI silenciosa, nao correcao.
        # Usado pelo botao Excel do optArquivo em Formsigprpdf (SIGPRPDF.optArquivo.
        # Option2.Picture = ..\framework\imagens\geral_excel_60.jpg). As variantes
        # realmente ausentes continuam na tabela: "excel.jpg" e cadastro_excel_60.jpg.
        'geral_fechar_60\.jpg'     = 'relatorio_sair_60.jpg'
        # Nomes corrompidos por strip-prefix bugado (task026/SIGREADS): "imagens\v" -> "ideo", "imagens\b" -> "otao"
        '"ideo\.jpg"'              = '"relatorio_video_26.jpg"'
        '"otao_encerrar\.jpg"'     = '"relatorio_sair_60.jpg"'
        # Nomes "bare" sem sufixo _26/_60 (legacy framework names que NAO existem em vbmp/)
        '"video\.jpg"'             = '"relatorio_video_26.jpg"'
        '"impressora\.jpg"'        = '"relatorio_impressora_26.jpg"'
        '"excel\.jpg"'             = '"geral_envelope_32.jpg"'
        '"botao_encerrar\.jpg"'    = '"relatorio_sair_60.jpg"'
        # Erro87 (2026-08-04, Formsigrechp/redtv/rehpr): nomes "cadastro_*" inventados por gerador — NAO existem em vbmp/
        'cadastro_imprimir_60\.jpg' = 'relatorio_impressora_26.jpg'
        'cadastro_excel_60\.jpg'    = 'geral_envelope_32.jpg'
    }

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # 1. Padroniza gc_4c_Icones -> gc_4c_CaminhoIcones
        if ($linha -match '\bgc_4c_Icones\b') {
            $antes = $linha
            $linha = $linha -replace '\bgc_4c_Icones\b', 'gc_4c_CaminhoIcones'
            Add-Correcao -Tipo "ICONES-VAR-PADRAO" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "gc_4c_Icones (legado) -> gc_4c_CaminhoIcones (Pattern #96)"
        }

        # 2. Substitui nomes de arquivo inexistentes em vbmp/
        foreach ($pattern in $substituicoes.Keys) {
            if ($linha -match $pattern) {
                $antes = $linha
                $linha = $linha -replace $pattern, $substituicoes[$pattern]
                Add-Correcao -Tipo "PICTURE-REPORT-INEXISTENTE" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "Icone $pattern nao existe em vbmp/ -> $($substituicoes[$pattern]) (Pattern #96)"
            }
        }

        $resultado += $linha
    }

    return $resultado
}

# =============================================================================
# Pattern #97: Forms REPORT (com cmg_4c_Botoes ou PROCEDURE CriarBotoesRelatorio)
# DEVEM ter cnt_4c_Cabecalho (container superior cinza com titulo). Se ausente,
# insere PROCEDURE ConfigurarCabecalho e a chamada antes de CriarBotoesRelatorio.
# Bug observado em Formsigatcrp.prg (2026-06-25). Template: FormSigReAac.prg.
# =============================================================================
function Corrigir-CabecalhoReportAusente {
    param([string[]]$Linhas)

    $ehReport = $false
    $temCabecalho = $false
    $linhaProcCriarBotoes = -1
    $linhaCallCriarBotoes = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)^\s*PROCEDURE\s+CriarBotoesRelatorio\b') {
            $ehReport = $true
            $linhaProcCriarBotoes = $i
        }
        if ($l -match '(?i)\bcmg_4c_Botoes\b') {
            $ehReport = $true
        }
        if ($l -match '(?i)\bcnt_4c_Cabecalho\b' -or $l -match '(?i)\bConfigurarCabecalho\b') {
            $temCabecalho = $true
        }
        if ($l -match '(?i)^\s*THIS\.CriarBotoesRelatorio\s*\(\s*\)') {
            $linhaCallCriarBotoes = $i
        }
    }

    if (-not $ehReport -or $temCabecalho) { return $Linhas }
    if ($linhaProcCriarBotoes -lt 0 -or $linhaCallCriarBotoes -lt 0) { return $Linhas }

    # Bloco template (FormSigReAac.prg:104-146 canonico)
    $bloco = @(
        '    *=========================================================================='
        '    * CONFIGURARCABECALHO - Container escuro superior com titulo do relatorio'
        '    *   Equivalente ao cntSombra do frmrelatorio legado.'
        '    *   Auto-inserido pelo CorretorAutomatico Pattern #97.'
        '    *=========================================================================='
        '    PROCEDURE ConfigurarCabecalho'
        '        THIS.AddObject("cnt_4c_Cabecalho", "Container")'
        '        WITH THIS.cnt_4c_Cabecalho'
        '            .Top         = 0'
        '            .Left        = 0'
        '            .Width       = THIS.Width'
        '            .Height      = 80'
        '            .BackStyle   = 1'
        '            .BackColor   = RGB(100, 100, 100)'
        '            .BorderWidth = 0'
        '            .Visible     = .T.'
        ''
        '            .AddObject("lbl_4c_Sombra", "Label")'
        '            WITH .lbl_4c_Sombra'
        '                .Top       = 22'
        '                .Left      = 22'
        '                .Width     = THISFORM.Width'
        '                .Height    = 30'
        '                .Caption   = THISFORM.Caption'
        '                .FontName  = "Tahoma"'
        '                .FontSize  = 14'
        '                .FontBold  = .T.'
        '                .ForeColor = RGB(0, 0, 0)'
        '                .BackStyle = 0'
        '                .Visible   = .T.'
        '            ENDWITH'
        ''
        '            .AddObject("lbl_4c_Titulo", "Label")'
        '            WITH .lbl_4c_Titulo'
        '                .Top       = 20'
        '                .Left      = 20'
        '                .Width     = THISFORM.Width'
        '                .Height    = 30'
        '                .Caption   = THISFORM.Caption'
        '                .FontName  = "Tahoma"'
        '                .FontSize  = 14'
        '                .FontBold  = .T.'
        '                .ForeColor = RGB(255, 255, 255)'
        '                .BackStyle = 0'
        '                .Visible   = .T.'
        '            ENDWITH'
        '        ENDWITH'
        '    ENDPROC'
        ''
    )

    # Recua ate o comentario que precede PROCEDURE CriarBotoesRelatorio
    $linhaInsercaoBloco = $linhaProcCriarBotoes
    for ($j = $linhaProcCriarBotoes - 1; $j -ge 0; $j--) {
        $l = $Linhas[$j]
        if ($l -match '^\s*\*' -or $l -match '^\s*$') {
            $linhaInsercaoBloco = $j
        } else {
            break
        }
    }

    # Detecta indentacao da chamada
    $indentCall = "                "
    if ($Linhas[$linhaCallCriarBotoes] -match '^(\s+)') {
        $indentCall = $Matches[1]
    }

    $resultado = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($i -eq $linhaInsercaoBloco) {
            foreach ($linhaBloco in $bloco) { $resultado += $linhaBloco }
        }
        if ($i -eq $linhaCallCriarBotoes) {
            $resultado += "${indentCall}THIS.ConfigurarCabecalho()"
        }
        $resultado += $Linhas[$i]
    }

    Add-Correcao -Tipo "REPORT-CABECALHO-AUSENTE" -Linha ($linhaProcCriarBotoes + 1) -Original "(REPORT sem cnt_4c_Cabecalho)" -Corrigido "ConfigurarCabecalho() inserido + chamado em InicializarForm" -Descricao "Form REPORT sem container superior cinza (cntSombra) - bloco padrao FormSigReAac.prg inserido (Pattern #97)"

    return $resultado
}

# =============================================================================
# Pattern #98: Labels em cnt_4c_Cabecalho (lbl_4c_Sombra/lbl_4c_Titulo) com
# AutoSize=.T. fazem o titulo passar atras dos botoes quando caption eh longo.
# Remove AutoSize=.T. e injeta Width=THIS.Width se ausente.
# Bug observado em Formsigrecmc.prg (2026-06-25).
# =============================================================================
function Corrigir-CabecalhoLabelsAutoSize {
    param([string[]]$Linhas)

    # Fase 1: detectar blocos WITH de lbl_4c_Sombra / lbl_4c_Titulo dentro de cnt_4c_Cabecalho
    # Heuristica: linha "WITH ...lbl_4c_(Sombra|Titulo)" inicia bloco, "ENDWITH" termina.
    $dentroLabel = $false
    $temAutoSizeT = $false
    $linhaAutoSize = -1
    $temWidth = $false
    $linhaIndent = "                "
    $blocoInicio = -1

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        [void]$resultado.Add($Linhas[$i])
    }

    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $l = $resultado[$i]

        if (-not $dentroLabel) {
            if ($l -match '(?i)^\s*WITH\s+.*lbl_4c_(Sombra|Titulo)\b') {
                # Verifica se eh dentro de cnt_4c_Cabecalho â€” olha atras (-15 linhas)
                $contextoCabecalho = $false
                $iniBusca = [Math]::Max(0, $i - 15)
                for ($j = $iniBusca; $j -lt $i; $j++) {
                    if ($resultado[$j] -match '(?i)cnt_4c_Cabecalho') { $contextoCabecalho = $true; break }
                }
                if ($contextoCabecalho) {
                    $dentroLabel = $true
                    $temAutoSizeT = $false
                    $linhaAutoSize = -1
                    $temWidth = $false
                    $blocoInicio = $i
                    $linhaIndent = "                "
                }
            }
            continue
        }

        # Dentro do bloco WITH ...lbl_*
        if ($l -match '(?i)^\s*ENDWITH\b') {
            # Aplica correcoes
            if ($temAutoSizeT) {
                # Substitui AutoSize=.T. por AutoSize=.F.
                $resultado[$linhaAutoSize] = $resultado[$linhaAutoSize] -replace '(?i)\.AutoSize\s*=\s*\.T\.', '.AutoSize  = .F.'
                Add-Correcao -Tipo "CABECALHO-AUTOSIZE-T" -Linha ($linhaAutoSize + 1) -Original "(AutoSize=.T. em lbl_4c_Cabecalho)" -Corrigido "AutoSize=.F." -Descricao "Label de cnt_4c_Cabecalho com AutoSize=.T. - caption longo passa atras dos botoes (Pattern #98)"
            }
            # Injeta Width=THIS.Width se nao havia (independente do AutoSize)
            if ($temAutoSizeT -and -not $temWidth) {
                $widthLine = "${linhaIndent}.Width     = THIS.Width"
                $heightLine = "${linhaIndent}.Height    = 30"
                # Inserir DEPOIS da linha do AutoSize corrigido
                $resultado.Insert($linhaAutoSize + 1, $widthLine)
                $resultado.Insert($linhaAutoSize + 2, $heightLine)
                # Pula linhas inseridas (shift index)
                $i += 2
                Add-Correcao -Tipo "CABECALHO-WIDTH-AUSENTE" -Linha ($linhaAutoSize + 2) -Original "(Width ausente apos AutoSize=.F.)" -Corrigido "Width=THIS.Width + Height=30 injetados" -Descricao "Sem Width explicito apos AutoSize=.F., Label fica com Width=100 default (Pattern #98)"
            }
            $dentroLabel = $false
            continue
        }

        # Detecta indentacao (primeira linha de propriedade)
        if ($l -match '^(\s+)\.[A-Z]' -and $linhaIndent -eq "                ") {
            $linhaIndent = $Matches[1]
        }

        if ($l -match '(?i)^\s*\.AutoSize\s*=\s*\.T\.') {
            $temAutoSizeT = $true
            $linhaAutoSize = $i
        }
        if ($l -match '(?i)^\s*\.Width\s*=') {
            $temWidth = $true
        }
    }

    # Converter ArrayList para string[]
    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #99: Standalone CommandButton (fora de CommandGroup) com .Picture +
# .Themes=.F. nao renderiza o icone. Substitui Themes=.F.->Themes=.T. e adiciona
# DisabledPicture (mesma imagem) se .Enabled=.F. estiver presente.
# Bug observado em Formsigrecmc.prg cmd_4c_Graficos (2026-06-25).
# Detecta APENAS standalone (WITH THIS.cmd_* ou WITH <container>.cmd_*),
# NUNCA WITH ...cmg_4c_Botoes.Buttons(N) (que mantem Themes=.F. canonico).
# =============================================================================
function Corrigir-StandaloneCommandButtonTheme {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    $dentroBloco = $false
    $linhaWithCmd = -1
    $temPicture = $false
    $temThemesF = $false
    $linhaThemesF = -1
    $temDisabledPic = $false
    $temEnabledF = $false
    $pictureExpr = ""
    $linhaIndent = "            "

    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $l = $resultado[$i]

        if (-not $dentroBloco) {
            # WITH THIS.cmd_4c_* (standalone) â€” EXCLUI Buttons(N) e cmg_4c_*
            if ($l -match '(?i)^\s*WITH\s+(THIS|THISFORM)\.\s*cmd_4c_\w+\s*$') {
                # Confirma que NAO eh Buttons(N) â€” heuristica pelo nome cmd_4c_ (Buttons sao acessados via cmg_4c_Botoes.Buttons(N))
                $dentroBloco = $true
                $linhaWithCmd = $i
                $temPicture = $false
                $temThemesF = $false
                $linhaThemesF = -1
                $temDisabledPic = $false
                $temEnabledF = $false
                $pictureExpr = ""
                $linhaIndent = "            "
            }
            continue
        }

        # Dentro de bloco WITH
        if ($l -match '(?i)^\s*ENDWITH\b') {
            if ($temPicture -and $temThemesF) {
                # Corrige Themes=.F. -> Themes=.T.
                $resultado[$linhaThemesF] = $resultado[$linhaThemesF] -replace '(?i)\.Themes\s*=\s*\.F\.', '.Themes           = .T.'
                Add-Correcao -Tipo "STANDALONE-BTN-THEMES-F" -Linha ($linhaThemesF + 1) -Original "(.Themes=.F. em standalone CommandButton com Picture)" -Corrigido ".Themes=.T." -Descricao "Standalone CommandButton com Picture+Themes=.F. nao renderiza icone (Pattern #99)"

                # Adiciona DisabledPicture se ausente (e tinha Enabled=.F.)
                if (-not $temDisabledPic -and $temEnabledF -and $pictureExpr -ne "") {
                    $disabledLine = "${linhaIndent}.DisabledPicture  = $pictureExpr"
                    # Inserir DEPOIS da linha do Themes corrigido
                    $resultado.Insert($linhaThemesF + 1, $disabledLine)
                    $i++
                    Add-Correcao -Tipo "STANDALONE-BTN-DISABLEDPIC" -Linha ($linhaThemesF + 2) -Original "(DisabledPicture ausente em standalone com Enabled=.F.)" -Corrigido ".DisabledPicture = $pictureExpr" -Descricao "Standalone CommandButton com Enabled=.F. precisa de DisabledPicture (Pattern #99)"
                }
            }
            $dentroBloco = $false
            continue
        }

        # Captura propriedades
        if ($l -match '^(\s+)\.[A-Z]' -and $linhaIndent -eq "            ") {
            $linhaIndent = $Matches[1]
        }

        if ($l -match '(?i)^\s*\.Picture\s*=\s*(.+?)\s*(\&\&.*)?$') {
            $temPicture = $true
            $pictureExpr = $Matches[1].Trim()
        }
        if ($l -match '(?i)^\s*\.DisabledPicture\s*=') {
            $temDisabledPic = $true
        }
        if ($l -match '(?i)^\s*\.Themes\s*=\s*\.F\.') {
            $temThemesF = $true
            $linhaThemesF = $i
        }
        if ($l -match '(?i)^\s*\.Enabled\s*=\s*\.F\.') {
            $temEnabledF = $true
        }
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #100: REPORT Buttons(3) deve ser "Arquivos Email" (envelope), NAO Excel
# =============================================================================
# Framework frmrelatorio.btnReport.Command3 (docs/FRAMEWORK_class_codigo_fonte.txt
# ~6644-6664): Picture=geral_envelope_32.jpg, Caption="\<Arquivos Email".
# O Name interno "DocExcel" eh apenas legado - induz o gerador ao erro de tratar
# como Excel + relatorio_excel_26.jpg. SCOPE: dentro de WITH .Buttons(3)/ENDWITH
# em CommandGroup REPORT (cmg_4c_Botoes). Bug observado em FormSigReAac.prg
# (2026-06-26, task025). Template canonico: FormSigReAac.prg:209-228.
# =============================================================================
function Corrigir-Buttons3RelatorioEmail {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    $dentroButtons3 = $false
    $linhaWithButtons3 = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta entrada em WITH ...Buttons(3) - aceita formato nested (.Buttons(3))
        # OU full path (THIS.cmg_4c_Botoes.Buttons(3) / cmg.Buttons(3) / etc.)
        if (-not $dentroButtons3 -and $linha -match '(?i)^\s*WITH\s+[\w\.]*\.?Buttons\s*\(\s*3\s*\)\s*$') {
            $dentroButtons3 = $true
            $linhaWithButtons3 = $i
        }
        # Saida do bloco (ENDWITH no mesmo nivel)
        elseif ($dentroButtons3 -and $linha -match '(?i)^\s*ENDWITH\s*$') {
            $dentroButtons3 = $false
        }
        elseif ($dentroButtons3) {
            # 1. Caption variantes de Excel/DocExcel -> "\<Arquivos Email"
            #    Cobre: "Excel", "Doc. Excel", "Doc.Excel", "DocExcel", "Doc Excel"
            #    (o Name interno legado eh "DocExcel" â€” induz gerador ao erro;
            #     Caption canonico do framework eh "\<Arquivos Email" com hotkey A)
            if ($linha -match '(?i)^(\s*\.Caption\s*=\s*)"(Excel|Doc\.? ?Excel|DocExcel)"(\s*(?:&&.*)?)$') {
                $antes = $linha
                $linha = $Matches[1] + '"\<Arquivos Email"' + $Matches[3]
                Add-Correcao -Tipo "REPORT-BTN3-CAPTION" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "Buttons(3) REPORT: Caption variante Excel/DocExcel -> '\<Arquivos Email' (framework btnReport.Command3 - Pattern #100 v2, Erro50 2026-07-17)"
            }
            # 1b. Caption sem barra invertida (hotkey perdido em sed anterior)
            elseif ($linha -match '(?i)^(\s*\.Caption\s*=\s*)"<Arquivos Email"(\s*(?:&&.*)?)$') {
                $antes = $linha
                $linha = $Matches[1] + '"\<Arquivos Email"' + $Matches[2]
                Add-Correcao -Tipo "REPORT-BTN3-HOTKEY" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "Buttons(3) REPORT: Caption '<Arquivos Email' -> '\<Arquivos Email' (restore hotkey A, Pattern #100 v2)"
            }
            # 2. Picture relatorio_excel_26.jpg -> geral_envelope_32.jpg
            elseif ($linha -match '(?i)^(\s*\.Picture\s*=\s*[^"]*")relatorio_excel_26\.jpg("(\s*(?:&&.*)?)?)$') {
                $antes = $linha
                $linha = $linha -replace 'relatorio_excel_26\.jpg', 'geral_envelope_32.jpg'
                Add-Correcao -Tipo "REPORT-BTN3-PICTURE" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "Buttons(3) REPORT: Picture relatorio_excel_26.jpg -> geral_envelope_32.jpg (Pattern #100)"
            }
            # 3. ToolTipText "Exportar para Excel" / "Gerar Uma Planilha Excel*" -> "Arquivos Email"
            elseif ($linha -match '(?i)^(\s*\.ToolTipText\s*=\s*)"(Exportar para Excel|Gerar Uma Planilha Excel.*)"(\s*(?:&&.*)?)$') {
                $antes = $linha
                $linha = $Matches[1] + '"Arquivos Email"' + $Matches[3]
                Add-Correcao -Tipo "REPORT-BTN3-TOOLTIP" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "Buttons(3) REPORT: ToolTipText -> 'Arquivos Email' (Pattern #100)"
            }
        }

        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #101: Buttons(N) de cmg_4c_Botoes (REPORT) com FontName="Tahoma"
# =============================================================================
# Framework frmrelatorio.btnReport.CommandN tem FontName="Comic Sans MS" e o
# SCX original NAO sobrescreve, entao a forma canonica eh "Comic Sans MS".
# Gerador frequentemente usa "Tahoma" por default. SCOPE: dentro de WITH
# .Buttons(N)/ENDWITH em CommandGroup REPORT (cmg_4c_Botoes) - aceita ambos
# formatos: WITH .Buttons(N) e WITH THIS.cmg_4c_Botoes.Buttons(N).
# Bug observado em FormSigReAac.prg (2026-06-26, task025).
# Template canonico: FormSigReAac.prg:169-250.
# =============================================================================
function Corrigir-ButtonsReportFontNameComicSans {
    param([string[]]$Linhas)

    # Heuristica REPORT: arquivo tem cmg_4c_Botoes em algum lugar
    $ehReport = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)\bcmg_4c_Botoes\b') {
            $ehReport = $true
            break
        }
    }
    if (-not $ehReport) {
        return $Linhas
    }

    $resultado = New-Object System.Collections.ArrayList
    $dentroButtons = $false
    $temFontName = $false
    $temFontSize = $false
    $linhaCaption = -1
    $linhaButtonsStart = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta entrada em WITH ...Buttons(N) - REPORT cmg_4c_Botoes
        # Aceita: WITH .Buttons(N) | WITH THIS.cmg_4c_Botoes.Buttons(N) | WITH <var>.Buttons(N)
        if (-not $dentroButtons -and $linha -match '(?i)^\s*WITH\s+[\w\.]*\.?Buttons\s*\(\s*\d+\s*\)\s*$') {
            $dentroButtons = $true
            $temFontName = $false
            $temFontSize = $false
            $linhaCaption = -1
            $linhaButtonsStart = $resultado.Count
            [void]$resultado.Add($linha)
            continue
        }

        # Saida do bloco - se faltava FontName/FontSize, injetar APOS .Caption
        if ($dentroButtons -and $linha -match '(?i)^\s*ENDWITH\s*$') {
            if (-not $temFontName -and $linhaCaption -ge 0) {
                # Detecta indentacao do Caption para usar a mesma
                $captionLine = [string]$resultado[$linhaCaption]
                $indent = ""
                if ($captionLine -match '^(\s+)\.') {
                    $indent = $Matches[1]
                }
                $novasLinhas = @()
                if (-not $temFontName) {
                    $novasLinhas += "${indent}.FontName        = `"Comic Sans MS`""
                }
                if (-not $temFontSize) {
                    $novasLinhas += "${indent}.FontSize        = 8"
                }
                # Inserir as novas linhas apos Caption
                $insertPos = $linhaCaption + 1
                foreach ($nl in $novasLinhas) {
                    $resultado.Insert($insertPos, $nl)
                    $insertPos++
                }
                Add-Correcao -Tipo "REPORT-BTN-FONT-MISSING" -Linha ($linhaButtonsStart + 1) -Original "Buttons(N) REPORT sem FontName/FontSize" -Corrigido "FontName='Comic Sans MS' + FontSize=8 injetados apos .Caption" -Descricao "Buttons(N) de cmg_4c_Botoes sem FontName/FontSize - injetando canonico Comic Sans MS / 8 (Pattern #101)"
            }
            $dentroButtons = $false
            [void]$resultado.Add($linha)
            continue
        }

        if ($dentroButtons) {
            # Substitui FontName "Tahoma" por "Comic Sans MS"
            if ($linha -match '(?i)^(\s*\.FontName\s*=\s*)"Tahoma"(\s*(?:&&.*)?)$') {
                $antes = $linha
                $linha = $Matches[1] + '"Comic Sans MS"' + $Matches[2]
                Add-Correcao -Tipo "REPORT-BTN-FONTNAME" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "Buttons(N) REPORT: FontName 'Tahoma' -> 'Comic Sans MS' (framework btnReport canonico - Pattern #101)"
                $temFontName = $true
            }
            elseif ($linha -match '(?i)^\s*\.FontName\s*=') {
                $temFontName = $true
            }

            if ($linha -match '(?i)^\s*\.FontSize\s*=') {
                $temFontSize = $true
            }

            if ($linha -match '(?i)^\s*\.Caption\s*=') {
                $linhaCaption = $resultado.Count
            }
        }

        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #102: Buttons(3) e Buttons(4) de cmg_4c_Botoes (REPORT) sem WordWrap=.T.
# =============================================================================
# Framework frmrelatorio.btnReport tem Command3.WordWrap=.T. (linha 6653) e
# Command4.WordWrap=.T. (linha 6673). Sem WordWrap, captions longos como
# "Arquivos Email" (14 chars) sao TRUNCADOS porque nao cabem em 1 linha dentro
# de 65-75px com Comic Sans MS bold-italic 8. Buttons(1)/(2) MANTEM WordWrap=.F.
# (default). SCOPE: arquivo com cmg_4c_Botoes (heuristica REPORT) + dentro de
# WITH ...Buttons(3)/(4) ENDWITH (aceita nested .Buttons(N) e full path).
# Bug em FormSigReAac.prg (2026-06-26, task025, imagem erro4.PNG).
# Template canonico: FormSigReAac.prg:211-230 (Buttons(3) com WordWrap=.T.).
# =============================================================================
function Corrigir-ButtonsReportWordWrap {
    param([string[]]$Linhas)

    # Heuristica REPORT: arquivo tem cmg_4c_Botoes em algum lugar
    $ehReport = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)\bcmg_4c_Botoes\b') {
            $ehReport = $true
            break
        }
    }
    if (-not $ehReport) {
        return $Linhas
    }

    $resultado = New-Object System.Collections.ArrayList
    $dentroButtons34 = $false
    $temWordWrap = $false
    $linhaCaption = -1
    $linhaButtonsStart = -1
    $btnIndex = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta entrada em WITH ...Buttons(3) ou Buttons(4) REPORT
        if (-not $dentroButtons34 -and $linha -match '(?i)^\s*WITH\s+[\w\.]*\.?Buttons\s*\(\s*([34])\s*\)\s*$') {
            $dentroButtons34 = $true
            $btnIndex = [int]$Matches[1]
            $temWordWrap = $false
            $linhaCaption = -1
            $linhaButtonsStart = $resultado.Count
            [void]$resultado.Add($linha)
            continue
        }

        # Saida do bloco - se faltava WordWrap, injetar ANTES do ENDWITH
        # (posicao segura — nao quebra multi-linha .Caption = ... + ; ...
        #  como acontecia quando injetavamos apos .Caption; bug Erro69/70
        #  em Formsigrecgp.prg — .WordWrap ficava entre primeira linha da
        #  Caption e continuacao, causando "Operator/operand type mismatch"
        #  na configurarpaginafiltros).
        if ($dentroButtons34 -and $linha -match '(?i)^\s*ENDWITH\s*$') {
            if (-not $temWordWrap -and $linhaCaption -ge 0) {
                $captionLine = [string]$resultado[$linhaCaption]
                $indent = ""
                if ($captionLine -match '^(\s+)\.') {
                    $indent = $Matches[1]
                }
                # Insere WordWrap AGORA (antes de adicionar o ENDWITH)
                [void]$resultado.Add("${indent}.WordWrap        = .T.")
                Add-Correcao -Tipo "REPORT-BTN-WORDWRAP" -Linha ($linhaButtonsStart + 1) -Original "Buttons($btnIndex) REPORT sem WordWrap" -Corrigido ".WordWrap = .T. injetado antes do ENDWITH" -Descricao "Buttons($btnIndex) de cmg_4c_Botoes sem WordWrap=.T. - caption pode ser truncado (framework btnReport.Command$btnIndex tem WordWrap=.T. - Pattern #102). Injecao no final do WITH para nao quebrar Caption multi-linha (correcao pos-Erro69/70)."
            }
            $dentroButtons34 = $false
            [void]$resultado.Add($linha)
            continue
        }

        if ($dentroButtons34) {
            if ($linha -match '(?i)^\s*\.WordWrap\s*=') {
                $temWordWrap = $true
            }
            if ($linha -match '(?i)^\s*\.Caption\s*=') {
                $linhaCaption = $resultado.Count
            }
        }

        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #103: grids dentro de forms REPORT precisam de HeaderHeight=0 +
# RowHeight=18 + FontName="Tahoma" (canonico frmrelatorio)
# =============================================================================
# Em forms REPORT (heuristica: arquivo contem cmg_4c_Botoes), os grids
# (grd_4c_*) seguem padrao canonico do framework frmrelatorio:
#   - HeaderHeight = 0 (header escondido; Label externa serve de pseudo-header)
#   - RowHeight = 18 (nao 16 que o gerador usa por default)
#   - FontName = "Tahoma" (nao "Verdana" que o gerador usa por default)
# SCOPE: dentro de WITH ...grd_4c_*/ENDWITH em arquivo REPORT. Substitui se
# .RowHeight = 16 -> 18, .FontName = "Verdana" -> "Tahoma" e INJETA
# .HeaderHeight = 0 se ausente. Bug em FormSIGREADS.prg (2026-06-26, task026).
# =============================================================================
function Corrigir-GridReportCanonico {
    param([string[]]$Linhas)

    # Heuristica REPORT: arquivo tem cmg_4c_Botoes em algum lugar
    $ehReport = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)\bcmg_4c_Botoes\b') {
            $ehReport = $true
            break
        }
    }
    if (-not $ehReport) {
        return $Linhas
    }

    $resultado = New-Object System.Collections.ArrayList
    $dentroGrid = $false
    $temHeaderHeight = $false
    $linhaWidthOuHeight = -1
    $linhaGridStart = -1

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta entrada em WITH ...grd_4c_*
        if (-not $dentroGrid -and $linha -match '(?i)^\s*WITH\s+[\w\.]*\.?grd_4c_\w+\s*$') {
            $dentroGrid = $true
            $temHeaderHeight = $false
            $linhaWidthOuHeight = -1
            $linhaGridStart = $resultado.Count
            [void]$resultado.Add($linha)
            continue
        }

        # Saida do bloco
        if ($dentroGrid -and $linha -match '(?i)^\s*ENDWITH\s*$') {
            if (-not $temHeaderHeight -and $linhaWidthOuHeight -ge 0) {
                # Detecta indentacao do .Width/.Height
                $widthLine = [string]$resultado[$linhaWidthOuHeight]
                $indent = ""
                if ($widthLine -match '^(\s+)\.') {
                    $indent = $Matches[1]
                }
                $resultado.Insert($linhaWidthOuHeight + 1, "${indent}.HeaderHeight       = 0")
                Add-Correcao -Tipo "REPORT-GRID-HEADERHEIGHT" -Linha ($linhaGridStart + 1) -Original "grd_4c_* REPORT sem HeaderHeight" -Corrigido ".HeaderHeight = 0 injetado apos .Width/.Height" -Descricao "grd_4c_* em form REPORT sem HeaderHeight=0 - headers ficam visiveis (Pattern #103)"
            }
            $dentroGrid = $false
            [void]$resultado.Add($linha)
            continue
        }

        if ($dentroGrid) {
            # Substitui RowHeight=16 -> 18
            if ($linha -match '(?i)^(\s*\.RowHeight\s*=\s*)16(\s*(?:&&.*)?)$') {
                $antes = $linha
                $linha = $Matches[1] + "18" + $Matches[2]
                Add-Correcao -Tipo "REPORT-GRID-ROWHEIGHT" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "grd_4c_* REPORT: RowHeight 16 -> 18 (canonico frmrelatorio - Pattern #103)"
            }

            # Substitui FontName "Verdana" -> "Tahoma"
            if ($linha -match '(?i)^(\s*\.FontName\s*=\s*)"Verdana"(\s*(?:&&.*)?)$') {
                $antes = $linha
                $linha = $Matches[1] + '"Tahoma"' + $Matches[2]
                Add-Correcao -Tipo "REPORT-GRID-FONTNAME" -Linha ($i + 1) -Original $antes.Trim() -Corrigido $linha.Trim() -Descricao "grd_4c_* REPORT: FontName 'Verdana' -> 'Tahoma' (canonico frmrelatorio - Pattern #103)"
            }

            # Marca se ja tem HeaderHeight
            if ($linha -match '(?i)^\s*\.HeaderHeight\s*=') {
                $temHeaderHeight = $true
            }

            # Lembra a ultima linha de Width/Height para inserir HeaderHeight depois
            if ($linha -match '(?i)^\s*\.(Width|Height)\s*=') {
                $linhaWidthOuHeight = $resultado.Count
            }
        }

        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #104: Standalone CommandButton auxiliar (SelTudo/Apaga ao lado de Grid)
#              OMITE .Picture inteira
# =============================================================================
# Bug: Botoes standalone auxiliares ao lado de grids de selecao (cmd_4c_SelTudo,
# cmd_4c_Apaga) sao gerados pelo pipeline SEM a linha .Picture = ... . O SCX
# original SEMPRE tem .Picture nesses botoes (framework imagens geral_marcar_26.jpg
# para Selecionar, cadastro_excluir_26.jpg para Desmarcar). O botao renderiza
# como retangulo branco 45x45 sem qualquer icone.
#
# Diferente do Pattern #99 (Themes=.F. bloqueando Picture DEFINIDO), aqui o
# .Picture esta AUSENTE â€” a linha nem foi gerada.
#
# Heuristica: se WITH cmd_4c_* tem .ToolTipText = "Selecionar"/"Desmarcar"/
# "Marcar Todos"/"Limpar" e NAO tem .Picture, injeta .Picture + .DisabledPicture
# conforme mapeamento canonico + normaliza .Themes = .T.
#
# SCOPE: apenas WITH ...cmd_4c_* (standalone), NUNCA cmg_4c_Botoes.Buttons(N).
# Bug em Formsigrecmc.prg (task052, erro6.PNG, 2026-07-01).
# =============================================================================
function Corrigir-StandaloneButtonPictureAusente {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    # Mapeamento canonico ToolTipText -> Icone (case-insensitive)
    $mapaIcones = @{
        'selecionar'    = 'geral_marcar_26.jpg'
        'marcar todos'  = 'geral_marcar_26.jpg'
        'marcar'        = 'geral_marcar_26.jpg'
        'desmarcar'     = 'cadastro_excluir_26.jpg'
        'limpar'        = 'cadastro_excluir_26.jpg'
    }

    $dentroBloco = $false
    $linhaWithCmd = -1
    $linhaEndWith = -1
    $temPicture = $false
    $temThemesF = $false
    $linhaThemesF = -1
    $tooltipCanonico = ""
    $linhaAncoraInsercao = -1
    $linhaIndent = "            "

    $i = 0
    while ($i -lt $resultado.Count) {
        $l = $resultado[$i]

        if (-not $dentroBloco) {
            # WITH ...cmd_4c_* (standalone) â€” EXCLUI Buttons(N) e cmg_4c_*
            if ($l -match '(?i)^\s*WITH\s+[\w\.]*cmd_4c_\w+\s*$') {
                $dentroBloco = $true
                $linhaWithCmd = $i
                $temPicture = $false
                $temThemesF = $false
                $linhaThemesF = -1
                $tooltipCanonico = ""
                $linhaAncoraInsercao = -1
                $linhaIndent = "            "
            }
            $i++
            continue
        }

        # Dentro de bloco WITH
        if ($l -match '(?i)^\s*ENDWITH\b') {
            $linhaEndWith = $i
            # Aplicar fix se: NAO tem Picture, tem tooltip canonico
            if (-not $temPicture -and $tooltipCanonico -ne "") {
                $icone = $mapaIcones[$tooltipCanonico]
                $pictureExpr = "gc_4c_CaminhoIcones + `"$icone`""

                # Ancorar insercao: usar linhaAncoraInsercao (linha do .Caption) ou linha antes do ENDWITH
                $inserirEm = if ($linhaAncoraInsercao -ge 0) { $linhaAncoraInsercao + 1 } else { $linhaEndWith }

                $pictureLine = "$linhaIndent.Picture         = $pictureExpr"
                $disabledLine = "$linhaIndent.DisabledPicture = $pictureExpr"

                $resultado.Insert($inserirEm, $pictureLine)
                $resultado.Insert($inserirEm + 1, $disabledLine)
                $i += 2
                $linhaEndWith += 2
                $linhaThemesF = if ($linhaThemesF -ge $inserirEm) { $linhaThemesF + 2 } else { $linhaThemesF }

                Add-Correcao -Tipo "STANDALONE-BTN-PICTURE-MISSING" -Linha ($inserirEm + 1) -Original "(.Picture ausente em standalone cmd_4c_* com ToolTipText='$tooltipCanonico')" -Corrigido ".Picture = $pictureExpr" -Descricao "Standalone CommandButton auxiliar sem .Picture (tooltip='$tooltipCanonico' -> $icone) - Pattern #104"

                # Se tem Themes=.F., promover para Themes=.T. (padrao standalone com Picture)
                if ($temThemesF -and $linhaThemesF -ge 0) {
                    $resultado[$linhaThemesF] = $resultado[$linhaThemesF] -replace '(?i)\.Themes\s*=\s*\.F\.', '.Themes          = .T.'
                    Add-Correcao -Tipo "STANDALONE-BTN-THEMES-NORM" -Linha ($linhaThemesF + 1) -Original "(.Themes=.F. em standalone com Picture injetado)" -Corrigido ".Themes = .T." -Descricao "Standalone CommandButton com Picture requer Themes=.T. - Pattern #104 (complementa #99)"
                }
            }
            $dentroBloco = $false
            $i++
            continue
        }

        # Captura indentacao no primeiro .Propriedade
        if ($l -match '^(\s+)\.[A-Z]' -and $linhaIndent -eq "            ") {
            $linhaIndent = $Matches[1]
        }

        if ($l -match '(?i)^\s*\.Picture\s*=') {
            $temPicture = $true
        }
        if ($l -match '(?i)^\s*\.Themes\s*=\s*\.F\.') {
            $temThemesF = $true
            $linhaThemesF = $i
        }
        if ($l -match '(?i)^\s*\.Caption\s*=') {
            $linhaAncoraInsercao = $i
        }
        if ($l -match '(?i)^\s*\.ToolTipText\s*=\s*"([^"]+)"') {
            $ttp = $Matches[1].Trim().ToLower()
            if ($mapaIcones.ContainsKey($ttp)) {
                $tooltipCanonico = $ttp
            }
        }

        $i++
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #105: SigCdOpe eh single-column â€” NUNCA usar `descrs`/`Descrs`
# =============================================================================
# Bug: Lookup FormBuscaAuxiliar e SELECT contra SigCdOpe referenciam coluna
# `descrs`/`Descrs` que NAO EXISTE. SigCdOpe tem `Dopes` (char(20)) que eh
# PK **E** descricao ao mesmo tempo.
#
# Sintoma runtime: "Variable 'DESCRS' is not found" em
# FormBuscaAuxiliar.ConfigurarGrid linha 327.
#
# Detecta e corrige 2 anti-patterns:
# (a) `mAddColuna("descrs"|"Descrs"|"DESCRS", ...)` dentro de bloco que
#     menciona "SigCdOpe" nas +/-15 linhas anteriores â€” remove a linha.
# (b) `SELECT ... Descrs ... FROM SigCdOpe` â€” remove Descrs da lista de
#     colunas do SELECT.
#
# Bug em Formsigrecmc.prg:1848 (task052, erro7.PNG, 2026-07-01) e
# FormSigReCmp.prg:1767/1813 (task045).
# =============================================================================
function Corrigir-SigCdOpeDescrsColuna {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    $i = 0
    while ($i -lt $resultado.Count) {
        $l = $resultado[$i]

        # Caso (a): mAddColuna("descrs"|"Descrs"|"DESCRS", ...) - remover se contexto SigCdOpe
        if ($l -match '(?i)mAddColuna\s*\(\s*"descrs"') {
            # Verifica se ha "SigCdOpe" nas 15 linhas anteriores (mesma procedure/lookup)
            $temSigCdOpe = $false
            $inicio = [Math]::Max(0, $i - 15)
            for ($j = $inicio; $j -lt $i; $j++) {
                if ($resultado[$j] -match '(?i)SigCdOpe') {
                    $temSigCdOpe = $true
                    break
                }
            }
            if ($temSigCdOpe) {
                $original = $l.Trim()
                $resultado.RemoveAt($i)
                Add-Correcao -Tipo "SIGCDOPE-DESCRS-MADDCOLUNA" -Linha ($i + 1) -Original $original -Corrigido "(linha removida)" -Descricao "SigCdOpe nao tem coluna 'descrs' - Pattern #105 removeu mAddColuna invalida"
                continue
            }
        }

        # Caso (b): SELECT com coluna Descrs de SigCdOpe
        # Padrao: "SELECT Dopes, Descrs FROM SigCdOpe" ou variantes
        if ($l -match '(?i)SELECT\s+.*\b[Dd]escrs\b.*FROM\s+SigCdOpe') {
            $original = $l.Trim()
            # Remove ", Descrs" ou "Descrs," (case-insensitive) apenas se seguido/precedido de Dopes
            $novaLinha = $l -replace '(?i),\s*[Dd]escrs\b', ''
            $novaLinha = $novaLinha -replace '(?i)\b[Dd]escrs\s*,\s*', ''
            if ($novaLinha -ne $l) {
                $resultado[$i] = $novaLinha
                Add-Correcao -Tipo "SIGCDOPE-DESCRS-SELECT" -Linha ($i + 1) -Original $original -Corrigido $novaLinha.Trim() -Descricao "SigCdOpe nao tem coluna 'Descrs' - Pattern #105 removeu do SELECT"
            }
        }

        $i++
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #106: CommandButton icone-only (Caption="") NUNCA setar Enabled=.F.
#              em runtime â€” icone some
# =============================================================================
# Bug: Standalone CommandButton com Caption="" + .Picture fica retangulo vazio
# quando .Enabled=.F. INDEPENDENTE de Themes=.T./F. Refina Pattern #99 que
# funciona apenas para botoes COM caption.
#
# Deteccao (2 passes):
#   Pass 1: Identifica cmd_4c_* declarados com .Caption = "" + .Picture
#           (icone-only) dentro de blocos WITH ... ENDWITH
#   Pass 2: Remove linhas <container>.cmd_4c_X.Enabled = .F./.T. no runtime
#           (fora do WITH inicial) para os cmd_4c_X identificados no pass 1
#
# Bug em Formsigrecmc.prg cmd_4c_SelTudo/cmd_4c_Apaga (task052, erro8.PNG,
# 2026-07-01). Solucao (a) da secao #110 â€” remove disable, mantendo apenas
# desabilitacao do controle FUNCIONAL alvo (grade).
# =============================================================================
function Corrigir-IconOnlyButtonDisableRuntime {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    # Pass 1: identificar cmd_4c_* icone-only
    # Otimizacao: pre-check por substring
    $iconOnlyButtons = @{}
    $dentroWith = $false
    $btnAtual = ""
    $temCaptionVazio = $false
    $temPicture = $false

    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $l = $resultado[$i]
        $lTrimmed = $l.TrimStart()

        if (-not $dentroWith) {
            # Pre-check: precisa comecar com WITH e conter cmd_4c_
            if ($lTrimmed.StartsWith('WITH ', [System.StringComparison]::OrdinalIgnoreCase) `
                -and $l.IndexOf('cmd_4c_', [System.StringComparison]::OrdinalIgnoreCase) -ge 0 `
                -and $l.IndexOf('Buttons(', [System.StringComparison]::OrdinalIgnoreCase) -lt 0) {
                if ($l -match '(?i)^\s*WITH\s+[\w\.]*\.?(cmd_4c_\w+)\s*$') {
                    $dentroWith = $true
                    $btnAtual = $Matches[1]
                    $temCaptionVazio = $false
                    $temPicture = $false
                }
            }
            continue
        }

        # Dentro de WITH â€” pre-check por substring
        if ($lTrimmed.StartsWith('ENDWITH', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($temCaptionVazio -and $temPicture) {
                $iconOnlyButtons[$btnAtual.ToLower()] = $true
            }
            $dentroWith = $false
            $btnAtual = ""
            continue
        }
        # .Caption = "" â€” pre-check
        if (-not $temCaptionVazio -and $lTrimmed.StartsWith('.Caption', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.Caption\s*=\s*""\s*(\&\&.*)?$') {
                $temCaptionVazio = $true
            }
        }
        # .Picture = ... â€” pre-check
        if (-not $temPicture -and $lTrimmed.StartsWith('.Picture', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.Picture\s*=\s*[^"''\s]') {
                $temPicture = $true
            }
        }
    }

    if ($iconOnlyButtons.Count -eq 0) {
        # Nada icone-only encontrado â€” nada a corrigir
        $saida = New-Object string[] $resultado.Count
        for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
        return $saida
    }

    # Pass 2: remover .Enabled = .F./.T. em runtime para botoes icone-only
    # Runtime = linha do tipo `<container>.cmd_4c_X.Enabled = ...` (NAO dentro de WITH)
    # Otimizacao: pre-check rapido por substring antes de rodar regex
    $removidas = 0
    $dentroWith = $false
    $i = 0
    while ($i -lt $resultado.Count) {
        $l = $resultado[$i]

        # Pre-check rapido: linha precisa conter ".cmd_4c_" e ".Enabled"
        # Isso pula 99% das linhas sem custo de regex
        $lTrimmed = $l.TrimStart()

        # Rastreia WITH/ENDWITH â€” pre-check por substring
        if ($lTrimmed.StartsWith('WITH ', [System.StringComparison]::OrdinalIgnoreCase) -or `
            $lTrimmed.StartsWith('WITH.', [System.StringComparison]::OrdinalIgnoreCase)) {
            $dentroWith = $true
            $i++
            continue
        }
        if ($lTrimmed.StartsWith('ENDWITH', [System.StringComparison]::OrdinalIgnoreCase)) {
            $dentroWith = $false
            $i++
            continue
        }

        if (-not $dentroWith -and $l.IndexOf('.cmd_4c_', [System.StringComparison]::OrdinalIgnoreCase) -ge 0 `
            -and $l.IndexOf('.Enabled', [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
            # Padrao simplificado: .cmd_4c_NOME.Enabled = valor
            if ($l -match '(?i)\.(cmd_4c_\w+)\.Enabled\s*=\s*(\.[TF]\.|par_\w+)') {
                $btnNome = $Matches[1].ToLower()
                if ($iconOnlyButtons.ContainsKey($btnNome)) {
                    $original = $l.Trim()
                    $resultado.RemoveAt($i)
                    $removidas++
                    Add-Correcao -Tipo "ICON-ONLY-BTN-DISABLE-REMOVED" -Linha ($i + 1) -Original $original -Corrigido "(linha removida)" -Descricao "CommandButton icone-only ${btnNome} - Enabled=.F./.T. em runtime some com icone - Pattern #106 removeu linha"
                    continue
                }
            }
        }

        $i++
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #107: Container de botoes overlay Grid com BackStyle=0 gera "ghost
#              trails" ao scrollar
# =============================================================================
# Bug: Container filho de Form contendo CommandButtons + BackStyle=0 (transparente)
# cuja bbox sobrepoe Grid irmao. Ao scrollar o grid, redraw parcial deixa
# "carimbos" dos botoes visiveis multiplicados na area do grid.
#
# Fix: forcar BackStyle=1 + BackColor=RGB(255,255,255) no container.
# (Nao alteramos Top para preservar layout intencional â€” SCX original pode
# ter Top < grid.bottom por design.)
#
# Deteccao (3 passes):
#   Pass 1: identifica bbox de todos Grid (grd_4c_* declarados via AddObject)
#           = (Top, Top+Height)
#   Pass 2: identifica Containers (cnt_4c_*) que contem CommandButton dentro
#           (via <container>.AddObject("cmd_4c_*", "CommandButton")) e captura
#           seu (Top, Top+Height, BackStyle)
#   Pass 3: para cada Container com BackStyle=0 cuja bbox sobrepoe alguma Grid
#           bbox â†’ forcar BackStyle=1 + injetar BackColor=RGB(255,255,255)
#
# Bug em FormBuscaAuxiliar.prg cnt_4c_Botoes (task052, Erro9.PNG, 2026-07-01)
# =============================================================================
function Corrigir-ContainerBotoesOverlayGrid {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    # ---------- Pass 1: bbox de Grids (grd_4c_*) ----------
    # Coleta apenas grid.Top e grid.Height do WITH block imediato
    $gridBBoxes = New-Object System.Collections.ArrayList

    # Erro501 (sweep 2026-10-06): Top/Height sao RELATIVOS AO PAI. Comparar o container
    # com TODA grid do arquivo acusou overlap entre a barra cnt_4c_Botoes da Page1
    # (Top 29..114) e grids de OUTRAS paginas/containers internos, e tornou opaca a barra
    # canonica do Formgpd (FormCor usa BackStyle = 0 - regra #11, ela fica sobre a faixa
    # do cabecalho). O caso original (FormBuscaAuxiliar) era form plano, sem paginas.
    # Agora cada bbox guarda o PAI (expressao antes de .grd_4c_X/.cnt_4c_X no WITH) e so
    # se compara grid e container do MESMO pai. Tambem so conta o WITH da PROPRIA grid
    # (linha terminando no nome dela), nao "WITH grd.Column3".
    $dentroGrid = $false
    $gridTop = 0
    $gridHeight = 0
    $gridPai = ""
    $temTop = $false
    $temHeight = $false

    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $l = $resultado[$i]
        $lTrimmed = $l.TrimStart()

        if (-not $dentroGrid) {
            if ($lTrimmed.StartsWith('WITH ', [System.StringComparison]::OrdinalIgnoreCase) `
                -and $l -match '(?i)^\s*WITH\s+(.+)\.grd_4c_\w+\s*$') {
                $dentroGrid = $true
                $gridPai = $Matches[1].Trim().ToLower()
                $gridTop = 0; $gridHeight = 0
                $temTop = $false; $temHeight = $false
            }
            continue
        }

        if ($lTrimmed.StartsWith('ENDWITH', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($temTop -and $temHeight) {
                [void]$gridBBoxes.Add(@{ Top = $gridTop; Bottom = $gridTop + $gridHeight; Pai = $gridPai })
            }
            $dentroGrid = $false
            continue
        }

        if (-not $temTop -and $lTrimmed.StartsWith('.Top', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.Top\s*=\s*(\d+)') {
                $gridTop = [int]$Matches[1]
                $temTop = $true
            }
        }
        if (-not $temHeight -and $lTrimmed.StartsWith('.Height', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.Height\s*=\s*(\d+)') {
                $gridHeight = [int]$Matches[1]
                $temHeight = $true
            }
        }
    }

    if ($gridBBoxes.Count -eq 0) {
        # Sem Grids no arquivo â€” nada a corrigir
        $saida = New-Object string[] $resultado.Count
        for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
        return $saida
    }

    # ---------- Pass 2: identifica cnt_4c_* que contem CommandButton ----------
    # Padrao tipico: <container>.AddObject("cmd_4c_*", "CommandButton")
    $containersComBotao = @{}
    foreach ($l in $resultado) {
        if ($l -match '(?i)(cnt_4c_\w+)\s*\.\s*AddObject\s*\(\s*"cmd_4c_\w+"\s*,\s*"CommandButton"') {
            $containersComBotao[$Matches[1].ToLower()] = $true
        }
    }

    if ($containersComBotao.Count -eq 0) {
        # Sem containers com botao â€” nada a corrigir
        $saida = New-Object string[] $resultado.Count
        for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
        return $saida
    }

    # ---------- Pass 3: para cada Container detectado, analisa bbox + BackStyle ----------
    # Se BackStyle=0 e bbox sobrepoe algum grid, injeta BackStyle=1 + BackColor branco
    $dentroCnt = $false
    $cntNome = ""
    $cntTop = 0
    $cntHeight = 0
    $temCntTop = $false
    $temCntHeight = $false
    $linhaBackStyle0 = -1
    $linhaIndent = "            "
    $temBackColor = $false
    $linhasCorrigidas = @{}

    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $l = $resultado[$i]
        $lTrimmed = $l.TrimStart()

        if (-not $dentroCnt) {
            if ($lTrimmed.StartsWith('WITH ', [System.StringComparison]::OrdinalIgnoreCase) `
                -and $l -match '(?i)^\s*WITH\s+(?:(.+)\.)?(cnt_4c_\w+)\s*$') {
                $candidato = $Matches[2].ToLower()
                if ($containersComBotao.ContainsKey($candidato)) {
                    $dentroCnt = $true
                    $cntNome = $candidato
                    $cntPai = "$($Matches[1])".Trim().ToLower()
                    $cntTop = 0; $cntHeight = 0
                    $temCntTop = $false; $temCntHeight = $false
                    $linhaBackStyle0 = -1
                    $temBackColor = $false
                    $linhaIndent = "            "
                }
            }
            continue
        }

        if ($lTrimmed.StartsWith('ENDWITH', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($temCntTop -and $temCntHeight -and $linhaBackStyle0 -ge 0) {
                $cntBottom = $cntTop + $cntHeight
                # Verifica overlap com algum grid
                $overlap = $false
                foreach ($gb in $gridBBoxes) {
                    if ($gb.Pai -ne $cntPai) { continue }   # outro pai: coordenadas nao comparaveis
                    if ($cntTop -lt $gb.Bottom -and $cntBottom -gt $gb.Top) {
                        $overlap = $true
                        break
                    }
                }
                if ($overlap) {
                    # Fix: BackStyle=0 -> BackStyle=1
                    $original = $resultado[$linhaBackStyle0].Trim()
                    $resultado[$linhaBackStyle0] = $resultado[$linhaBackStyle0] -replace '(?i)\.BackStyle\s*=\s*0', '.BackStyle = 1'
                    Add-Correcao -Tipo "CNT-OVERLAY-GRID-BACKSTYLE" -Linha ($linhaBackStyle0 + 1) -Original $original -Corrigido $resultado[$linhaBackStyle0].Trim() -Descricao "Container ${cntNome} sobrepoe Grid com BackStyle=0 (ghost trails) - Pattern #107 forcou BackStyle=1"

                    # Injeta BackColor se ausente
                    if (-not $temBackColor) {
                        $backColorLine = "${linhaIndent}.BackColor = RGB(255, 255, 255)"
                        $resultado.Insert($linhaBackStyle0 + 1, $backColorLine)
                        $i++
                        Add-Correcao -Tipo "CNT-OVERLAY-GRID-BACKCOLOR" -Linha ($linhaBackStyle0 + 2) -Original "(BackColor ausente)" -Corrigido ".BackColor = RGB(255, 255, 255)" -Descricao "Container ${cntNome} ganhou BackColor branco para BackStyle=1 funcionar - Pattern #107"
                    }
                }
            }
            $dentroCnt = $false
            $cntNome = ""
            continue
        }

        # Captura indentacao
        if ($linhaIndent -eq "            " -and $l -match '^(\s+)\.[A-Z]') {
            $linhaIndent = $Matches[1]
        }

        if (-not $temCntTop -and $lTrimmed.StartsWith('.Top', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.Top\s*=\s*(\d+)') {
                $cntTop = [int]$Matches[1]
                $temCntTop = $true
            }
        }
        if (-not $temCntHeight -and $lTrimmed.StartsWith('.Height', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.Height\s*=\s*(\d+)') {
                $cntHeight = [int]$Matches[1]
                $temCntHeight = $true
            }
        }
        if ($linhaBackStyle0 -lt 0 -and $lTrimmed.StartsWith('.BackStyle', [System.StringComparison]::OrdinalIgnoreCase)) {
            if ($l -match '(?i)^\s*\.BackStyle\s*=\s*0\b') {
                $linhaBackStyle0 = $i
            }
        }
        if (-not $temBackColor -and $lTrimmed.StartsWith('.BackColor', [System.StringComparison]::OrdinalIgnoreCase)) {
            $temBackColor = $true
        }
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #108: OptionGroup.Buttons(N).Value != 0 marca todos radio buttons
# =============================================================================
# Bug: Dentro de bloco `WITH ...Buttons(N)` (OptionGroup), setar `.Value = M`
# com M != 0 faz radio button aparecer marcado. Se multiplos Buttons(N) tem
# .Value = N (2, 3, 4, ...), TODOS aparecem selecionados de uma vez porque
# VFP9 trata qualquer nao-zero como truthy.
#
# Deteccao:
#   - Bloco WITH ...Buttons(N)/ENDWITH (qualquer profundidade de container)
#   - Dentro do bloco, linha .Value = M onde M > 1
#   - Remove a linha
#
# SCOPE: apenas Buttons(N) â€” nao afeta OptionGroup.Value ou controles standalone.
# NAO afeta CommandGroup.Buttons(N) (esses nao tem semantica de radio).
#
# Bug em Formsigregli.prg (task108, 2026-07-01) em 5 OptionGroups.
# =============================================================================
function Corrigir-OptionButtonValueSpurio {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    # Passo 1: identificar todos os OptionGroups (para restringir a Buttons de OG, nao CG)
    # Heuristica simples: se arquivo contem `AddObject("*", "OptionGroup")` para o nome
    # que aparece em `WITH ...NOME.Buttons(N)`, entao eh OptionGroup Buttons.
    $optionGroupNames = @{}
    foreach ($l in $resultado) {
        if ($l -match '(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"OptionGroup"') {
            $optionGroupNames[$Matches[1].ToLower()] = $true
        }
    }

    if ($optionGroupNames.Count -eq 0) {
        # Sem OptionGroups â€” nada a corrigir
        $saida = New-Object string[] $resultado.Count
        for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
        return $saida
    }

    # Passo 2: percorrer o arquivo procurando `WITH ...Buttons(N)` de OptionGroup
    $dentroButtonsOG = $false
    $removidas = 0
    $i = 0
    while ($i -lt $resultado.Count) {
        $l = $resultado[$i]
        $lTrimmed = $l.TrimStart()

        if (-not $dentroButtonsOG) {
            # Pre-check por substring: linha comeca com WITH e contem Buttons(
            if ($lTrimmed.StartsWith('WITH ', [System.StringComparison]::OrdinalIgnoreCase) `
                -and $l.IndexOf('Buttons(', [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
                # Extrair o nome do OG imediatamente antes de .Buttons(
                if ($l -match '(?i)WITH\s+[\w\.]*\.?(\w+)\s*\.Buttons\s*\(\s*\d+\s*\)\s*$') {
                    $ogNome = $Matches[1].ToLower()
                    if ($optionGroupNames.ContainsKey($ogNome)) {
                        $dentroButtonsOG = $true
                    }
                }
            }
            $i++
            continue
        }

        # Dentro de WITH ...Buttons(N)
        if ($lTrimmed.StartsWith('ENDWITH', [System.StringComparison]::OrdinalIgnoreCase)) {
            $dentroButtonsOG = $false
            $i++
            continue
        }

        # Detectar .Value = M onde M >= 2 (numero literal)
        if ($l -match '(?i)^\s*\.Value\s*=\s*(\d+)\s*(\&\&.*)?$') {
            $valorNumerico = [int]$Matches[1]
            if ($valorNumerico -ge 2) {
                $original = $l.Trim()
                $resultado.RemoveAt($i)
                $removidas++
                Add-Correcao -Tipo "OPTIONBTN-VALUE-SPURIO" -Linha ($i + 1) -Original $original -Corrigido "(linha removida)" -Descricao "OptionButton.Value=$valorNumerico dentro de Buttons(N) marca todos radios (VFP9 trata como truthy) - Pattern #108 removeu linha"
                continue
            }
        }

        $i++
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

# =============================================================================
# Pattern #109: TornarControlesVisiveis skip com LOOP deixa sub-controles hidden
# =============================================================================
# Bug: Metodo recursivo TornarControlesVisiveis tem skip para containers
# hidden-por-default (`IF INLIST(...) LOOP ENDIF`). O LOOP pula TANTO setar
# Visible do container QUANTO recursar dentro dele. Sub-controles ficam
# Visible=.F. permanente â€” container aparece vazio quando mostrado depois.
#
# Fix: injetar bloco recursivo `IF PEMSTATUS/ControlCount > 0 / THIS.TCV(...) /
# ENDIF` ANTES do LOOP, para tornar sub-controles visiveis preservando Visible
# do container.
#
# Deteccao:
#   - PROCEDURE TornarControlesVisiveis
#   - IF INLIST(...) na proxima linha (padrao skip list)
#   - LOOP na linha seguinte (ate ~4 linhas apos IF)
#   - ENDIF depois do LOOP
#   - NAO ha `THIS.TornarControlesVisiveis(` entre IF e LOOP
#
# Bug em Formsigregli.prg (task108, 2026-07-01) â€” containers cnt_4c_Etiquetas/
# Relacao apareciam vazios ao usuario selecionar Tipo de Impressao.
# =============================================================================
function Corrigir-TornarControlesVisiveisSkipRecursivo {
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    # Pre-check: arquivo precisa conter TornarControlesVisiveis
    $temTCV = $false
    foreach ($l in $resultado) {
        if ($l -match '(?i)PROCEDURE\s+TornarControlesVisiveis\b') {
            $temTCV = $true
            break
        }
    }
    if (-not $temTCV) {
        $saida = New-Object string[] $resultado.Count
        for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
        return $saida
    }

    # Percorrer: dentro de TornarControlesVisiveis, achar `IF INLIST` seguido de LOOP
    # em ate ~4 linhas, sem THIS.TornarControlesVisiveis(...) entre eles
    $dentroTCV = $false
    $iEndProc = -1
    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $l = $resultado[$i]
        $lTrimmed = $l.TrimStart()

        if ($lTrimmed -match '(?i)^PROCEDURE\s+TornarControlesVisiveis\b') {
            $dentroTCV = $true
            continue
        }
        if ($dentroTCV -and $lTrimmed -match '(?i)^ENDPROC\b') {
            $iEndProc = $i
            $dentroTCV = $false
            continue
        }

        if (-not $dentroTCV) { continue }

        # Detectar IF INLIST(...) â€” padrao skip list
        if ($lTrimmed -match '(?i)^IF\s+INLIST\s*\(') {
            $iIf = $i
            # Buscar LOOP nas proximas 4 linhas
            $iLoop = -1
            $temRecursao = $false
            for ($j = $i + 1; $j -lt [Math]::Min($i + 5, $resultado.Count); $j++) {
                $lj = $resultado[$j].TrimStart()
                if ($lj -match '(?i)THIS\.TornarControlesVisiveis\s*\(') {
                    $temRecursao = $true
                    break
                }
                if ($lj -match '(?i)^LOOP\b') {
                    $iLoop = $j
                    break
                }
                if ($lj -match '(?i)^ENDIF\b') {
                    # ENDIF sem LOOP intermediario â€” nao eh padrao skip
                    break
                }
            }

            if ($iLoop -gt 0 -and -not $temRecursao) {
                # Injetar bloco recursivo antes do LOOP
                # Captura indentacao do LOOP
                $loopLine = $resultado[$iLoop]
                $loopIndent = ""
                if ($loopLine -match '^(\s*)LOOP') {
                    $loopIndent = $Matches[1]
                }

                $bloco = @(
                    "${loopIndent}*-- Container preserva estado inicial, mas recursar para sub-controles Visible=.T.",
                    "${loopIndent}IF PEMSTATUS(loc_oControl, `"ControlCount`", 5) AND loc_oControl.ControlCount > 0",
                    "${loopIndent}    THIS.TornarControlesVisiveis(loc_oControl)",
                    "${loopIndent}ENDIF"
                )

                # Inserir na posicao do LOOP (antes)
                for ($k = $bloco.Count - 1; $k -ge 0; $k--) {
                    $resultado.Insert($iLoop, $bloco[$k])
                }
                $iLoop += $bloco.Count
                $i = $iLoop  # continuar apos o LOOP

                Add-Correcao -Tipo "TCV-SKIP-SEM-RECURSAO" -Linha ($iIf + 1) -Original "IF INLIST(...) ... LOOP (sem recursao)" -Corrigido "Bloco recursivo injetado antes do LOOP" -Descricao "TornarControlesVisiveis skip com LOOP pula sub-controles - Pattern #109 injetou recursao"
                continue
            }
        }
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

function Corrigir-fAcessoEmpresa {
    <#
        Pattern #110 - fAcessoEmpresa() do Framework legado NAO foi portada.
        Chamadas diretas quebram runtime com "File 'facessoempresa.prg' does not exist".

        MODO CHECK (3 args, retorna boolean):
            fAcessoEmpresa(usu, "C"|"D", cod)  ->  VerificarAcessoEmpresa(usu, cod)
        Auto-fix aplicado.

        MODO LOOKUP (5 args, popula 2 textboxes):
            fAcessoEmpresa(usu, "C"|"D", val, oCod, oDsc)  ->  bloco FormBuscaAuxiliar multi-linha
        NAO auto-fix (contexto do form necessario). Insere comentario-warning acima da chamada.
    #>
    param([string[]]$Linhas)

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    # Regex para chamada single-line: captura contexto (`=`, `!` ou nada) + argumentos
    $rxCall = '(?i)fAcessoEmpresa\s*\(([^)]*)\)'

    for ($i = 0; $i -lt $resultado.Count; $i++) {
        $linha = [string]$resultado[$i]

        # Pular linhas de comentario (* ou && inicial apos whitespace)
        $lTrim = $linha.TrimStart()
        if ($lTrim.StartsWith('*') -or $lTrim.StartsWith('&&')) { continue }

        if ($linha -notmatch $rxCall) { continue }

        $argsRaw = $Matches[1]

        # Contar argumentos: split por virgula (args nao contem virgula em strings do padrao)
        $argsList = $argsRaw -split ',' | ForEach-Object { $_.Trim() }
        $nArgs = $argsList.Count

        if ($nArgs -eq 3) {
            # MODO CHECK: fAcessoEmpresa(usu, "modo", cod) -> VerificarAcessoEmpresa(usu, cod)
            $usu = $argsList[0]
            $cod = $argsList[2]
            $original = $linha.Trim()
            $chamadaOriginal = $Matches[0]
            $novaChamada = "VerificarAcessoEmpresa($usu, $cod)"
            $linha = $linha.Replace($chamadaOriginal, $novaChamada)
            $resultado[$i] = $linha

            Add-Correcao -Tipo "FACESSOEMPRESA-CHECK" -Linha ($i + 1) -Original $original -Corrigido $linha.Trim() -Descricao "fAcessoEmpresa(3-args) NAO portada -> VerificarAcessoEmpresa(usu, cod) - Pattern #110"
        }
        elseif ($nArgs -eq 5) {
            # MODO LOOKUP: 5 args exige bloco FormBuscaAuxiliar multi-linha.
            # Nao auto-fix. Injeta comentario-warning ACIMA se ainda nao existe.
            $indent = ($linha -replace '^(\s*).*$','$1')
            $warning = "${indent}*!! CORRETOR #110: fAcessoEmpresa() NAO existe na nova arquitetura. Substituir por bloco FormBuscaAuxiliar apontando SigCdEmp (chave Cemps modo C, Razas modo D). Ver Formsigatcrp.prg:2278-2378."

            $jaTemWarning = ($i -gt 0) -and ([string]$resultado[$i - 1]).Contains("CORRETOR #110")
            if (-not $jaTemWarning) {
                $resultado.Insert($i, $warning)
                $i++  # pular o warning inserido

                Add-Correcao -Tipo "FACESSOEMPRESA-LOOKUP-WARN" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(warning-comment injetado acima)" -Descricao "fAcessoEmpresa(5-args) NAO portada - lookup requer bloco FormBuscaAuxiliar manual - Pattern #110 injetou warning"
            }
        }
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

function Corrigir-CommandButtonRecordMarkInvalido {
    <#
        Pattern #111 - .RecordMark / .DeleteMark sao propriedades EXCLUSIVAS de Grid.
        Gerador copia esse par de blocos WITH de Grid e cola em WITH de CommandButton
        adjacente (padrao classico: cmd_4c_SelXxx/cmd_4c_DslXxx ao lado de grids de
        selecao multipla). VFP9 trava com "Property RECORDMARK is not found" ao
        instanciar o form. Erro eh engolido pelo TRY/CATCH silencioso em
        InicializarForm -> CREATEOBJECT retorna .F. -> menu mostra "VARTYPE retornou: L".

        Estrategia:
        - Fase 1: mapear objetos por tipo via AddObject("<nome>", "<tipo>")
        - Fase 2: dentro de blocos WITH <objetoNaoGrid>, remover linhas
                  .RecordMark = .F. e .DeleteMark = .F.
        - Grid e derivados (GridBase) sao PRESERVADOS
    #>
    param([string[]]$Linhas)

    # Fase 1: mapear todos os AddObject e classificar por tipo
    $objsGrid = [System.Collections.Generic.HashSet[string]]@()
    $objsNaoGrid = [System.Collections.Generic.HashSet[string]]@()

    for ($k = 0; $k -lt $Linhas.Count; $k++) {
        if ($Linhas[$k] -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"([^"]+)"\s*\)') {
            $nome = $Matches[1]
            $tipo = $Matches[2]
            if ($tipo -match '(?i)^(Grid|GridBase)$') {
                [void]$objsGrid.Add($nome)
            } else {
                [void]$objsNaoGrid.Add($nome)
            }
        }
    }

    if ($objsNaoGrid.Count -eq 0) {
        return $Linhas
    }

    # Fase 2: percorrer procurando WITH <objNaoGrid> ... ENDWITH e remover RecordMark/DeleteMark
    $resultado = New-Object System.Collections.ArrayList
    $dentroWithNaoGrid = $false
    $contadorWith = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = [string]$Linhas[$i]

        # Detectar WITH que abre bloco sobre objeto nao-Grid
        if ($linha -match '(?i)^\s*WITH\s+') {
            $ehNaoGrid = $false
            foreach ($nome in $objsNaoGrid) {
                # Match: WITH ...<obj>  (final da linha eh o nome do objeto)
                if ($linha -match "(?i)\.$([regex]::Escape($nome))\s*$") {
                    $ehNaoGrid = $true
                    break
                }
            }
            if ($ehNaoGrid) {
                $dentroWithNaoGrid = $true
                $contadorWith = 1
                [void]$resultado.Add($linha)
                continue
            }
        }

        if ($dentroWithNaoGrid) {
            # Nested WITH
            if ($linha -match '(?i)^\s*WITH\s+') {
                $contadorWith++
            }
            if ($linha -match '(?i)^\s*ENDWITH\b') {
                $contadorWith--
                if ($contadorWith -le 0) {
                    $dentroWithNaoGrid = $false
                }
            }

            # Remover .RecordMark = .F. ou .DeleteMark = .F.
            if ($linha -match '(?i)^\s*\.(RecordMark|DeleteMark)\s*=\s*\.F\.\s*$') {
                $prop = $Matches[1]
                Add-Correcao -Tipo "CMDBTN-RECORDMARK-INVALIDO" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(linha removida)" -Descricao ".$prop nao existe em CommandButton/Label/Container/etc â€” so em Grid. Runtime error 'Property $($prop.ToUpper()) is not found' - Pattern #111"
                continue
            }
        }

        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #116: Corrigir-FwProgressBarStubMembros
# Garante que o stub `classes/fwprogressbar.prg` expoe TODOS os membros
# esperados pela interface do framework legado.
#
# Membros obrigatorios:
#   Labels: Titulo, SubTitulo, Rodape, lblPercentage
#   Shapes: shpThermBg, shpThermBar
#   Metodos: Init, Update, Complete (nao validados aqui -- validacao textual)
#
# Se algum Label estiver ausente, o pattern injeta ADD OBJECT canonico antes
# de "PROCEDURE Init" e ajusta Height (+18 por Label adicionado).
#
# Origem: Bug Erro26 (2026-07-07) - Formsigrepes.prg linha 4562 estourou
#         "Unknown member RODAPE" porque o stub nao tinha o Label Rodape.
# Regra:  Se codigo migrado usa membro do fwprogressbar que nao existe no
#         stub, ADICIONAR AO STUB (NUNCA alterar o form migrado).
#
# Este pattern NAO participa do pipeline per-file (Invoke-CorrecaoAutomatica).
# Deve ser chamado explicitamente (uma vez por sweep) por
# CorrigirTodosFormularios.ps1 ou apos qualquer edicao ao stub.
#==============================================================================
function Corrigir-FwProgressBarStubMembros {
    param(
        [string]$StubPath = (Join-Path (Get-RaizRepo4c) "projeto\app\classes\fwprogressbar.prg")
    )

    if (-not (Test-Path $StubPath)) {
        Write-Host "AVISO Pattern #116: stub fwprogressbar.prg nao encontrado em $StubPath" -ForegroundColor Yellow
        return $false
    }

    # Interface esperada (Labels canonicos alinhados verticalmente no stub)
    $labelsCanonicos = [ordered]@{
        'Titulo'        = @{ Top =  8; FontSize = 9; FontBold = $true;  Alignment = 0; Descricao = 'titulo principal' }
        'SubTitulo'     = @{ Top = 28; FontSize = 8; FontBold = $false; Alignment = 0; Descricao = 'subtitulo / categoria' }
        'lblPercentage' = @{ Top = 68; FontSize = 8; FontBold = $false; Alignment = 2; Descricao = 'percentual (auto-atualizado por Update)' }
        'Rodape'        = @{ Top = 86; FontSize = 8; FontBold = $false; Alignment = 2; Descricao = 'mensagens auxiliares (<ESC> para interromper...)' }
    }

    $conteudo = [System.IO.File]::ReadAllText($StubPath, [System.Text.Encoding]::GetEncoding(1252))
    $linhas = $conteudo -split "`r`n|`n"

    $membrosFaltando = @()
    foreach ($nome in $labelsCanonicos.Keys) {
        $regex = "(?i)^\s*ADD OBJECT\s+$nome\s+AS\s+Label"
        $encontrado = $false
        foreach ($linha in $linhas) {
            if ($linha -match $regex) { $encontrado = $true; break }
        }
        if (-not $encontrado) { $membrosFaltando += $nome }
    }

    if ($membrosFaltando.Count -eq 0) {
        Write-Host "Pattern #116: fwprogressbar stub completo (Titulo/SubTitulo/Rodape/lblPercentage OK)" -ForegroundColor Gray
        return $true
    }

    Write-Host "Pattern #116: fwprogressbar stub incompleto - faltam: $($membrosFaltando -join ', ')" -ForegroundColor Yellow

    # Backup
    Copy-Item -Path $StubPath -Destination "$StubPath.bak" -Force

    # Localiza ponto de insercao: linha imediatamente antes de "PROCEDURE Init"
    $idxInsercao = -1
    for ($i = 0; $i -lt $linhas.Count; $i++) {
        if ($linhas[$i] -match '(?i)^\s*PROCEDURE\s+Init\b') {
            # Recua ate linha em branco anterior (ou usa a propria linha)
            $idxInsercao = $i
            while ($idxInsercao -gt 0 -and [string]::IsNullOrWhiteSpace($linhas[$idxInsercao - 1])) {
                $idxInsercao--
            }
            break
        }
    }
    if ($idxInsercao -lt 0) {
        # Fallback: antes de ENDDEFINE
        for ($i = $linhas.Count - 1; $i -ge 0; $i--) {
            if ($linhas[$i] -match '(?i)^\s*ENDDEFINE\b') { $idxInsercao = $i; break }
        }
    }
    if ($idxInsercao -lt 0) {
        Write-Host "Pattern #116: nao foi possivel localizar ponto de insercao (PROCEDURE Init / ENDDEFINE)" -ForegroundColor Red
        return $false
    }

    # Gera blocos ADD OBJECT para membros faltantes
    $blocos = New-Object System.Collections.ArrayList
    foreach ($nome in $membrosFaltando) {
        $spec = $labelsCanonicos[$nome]
        [void]$blocos.Add("    *-- Pattern #116: $nome ($($spec.Descricao))")
        [void]$blocos.Add("    ADD OBJECT $nome AS Label WITH ;")
        [void]$blocos.Add("        Top       = $($spec.Top), ;")
        [void]$blocos.Add("        Left      = 10, ;")
        [void]$blocos.Add("        Width     = 360, ;")
        [void]$blocos.Add("        Height    = $(if ($nome -eq 'Titulo') { 18 } else { 14 }), ;")
        [void]$blocos.Add("        AutoSize  = .F., ;")
        [void]$blocos.Add("        Alignment = $($spec.Alignment), ;")
        [void]$blocos.Add("        FontName  = `"Tahoma`", ;")
        [void]$blocos.Add("        FontSize  = $($spec.FontSize), ;")
        if ($spec.FontBold) { [void]$blocos.Add("        FontBold  = .T., ;") }
        [void]$blocos.Add("        BackStyle = 0, ;")
        [void]$blocos.Add("        Caption   = `"`"")
        [void]$blocos.Add("")
    }

    # Reconstroi linhas: [0..idxInsercao-1] + blocos + [idxInsercao..end]
    $novasLinhas = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $idxInsercao; $i++) { [void]$novasLinhas.Add($linhas[$i]) }
    foreach ($ln in $blocos) { [void]$novasLinhas.Add($ln) }
    for ($i = $idxInsercao; $i -lt $linhas.Count; $i++) { [void]$novasLinhas.Add($linhas[$i]) }

    # Ajusta Height do form (+18 por Label adicionado)
    $heightExtra = 18 * $membrosFaltando.Count
    for ($i = 0; $i -lt $novasLinhas.Count; $i++) {
        if ($novasLinhas[$i] -match '^(\s*Height\s*=\s*)(\d+)(\s*)$') {
            $novoValor = [int]$Matches[2] + $heightExtra
            $novasLinhas[$i] = "$($Matches[1])$novoValor$($Matches[3])"
            break
        }
    }

    # Salva com encoding VFP9 compativel (cp1252)
    $conteudoFinal = ($novasLinhas -join "`r`n")
    [System.IO.File]::WriteAllText($StubPath, $conteudoFinal, [System.Text.Encoding]::GetEncoding(1252))

    foreach ($nome in $membrosFaltando) {
        Add-Correcao -Tipo "FWPROGRESSBAR-STUB-MEMBRO" -Linha $idxInsercao -Original "(ausente)" -Corrigido "ADD OBJECT $nome AS Label" -Descricao "Pattern #116: membro '$nome' adicionado ao stub classes/fwprogressbar.prg. Membros esperados pela interface do framework legado nao podem estar ausentes -- forms migrados quebrariam com 'Unknown member $($nome.ToUpper())'."
    }

    Write-Host "Pattern #116: adicionados $($membrosFaltando.Count) Label(s) ao stub, Height +$heightExtra" -ForegroundColor Green
    return $true
}

#==============================================================================
# Pattern #117: Corrigir-ReportFormSemGuard
# Detecta chamadas REPORT FORM via macro substitution (`REPORT FORM &<var>.`)
# sem guard IF FILE() e substitui por helper canonico THIS.ExecutarReportForm.
#
# ANTES:
#   LOCAL loc_cReportPathX
#   loc_cReportPathX = gc_4c_CaminhoReports + "SIGREPEX"
#   REPORT FORM &loc_cReportPathX. PREVIEW NOCONSOLE
#
# DEPOIS:
#   THIS.ExecutarReportForm("SIGREPEX", "PREVIEW")
#
# Se helper ExecutarReportForm nao existe no arquivo, injeta antes da primeira
# procedure que emite REPORT FORM. Modos: PREVIEW / PRINTER_PROMPT / PRINTER.
#
# Origem: Bug Erro27 (2026-07-07) - Formsigrepes.prg linha 5533 procedure
#         Visualizacao estourou "File does not exist" ao abrir SIGREPEX.frx
#         (nao portado). Runtime nao indicava qual FRX faltava. Helper mostra
#         path completo pro dev criar.
#==============================================================================
function Corrigir-ReportFormSemGuard {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex para linha REPORT FORM &<var>[.] OU REPORT FORM (<var>), <SUFIXO> [NOCONSOLE]
    # Cobre duas formas:
    #   (a) Macro:      REPORT FORM &loc_cReportPath.  PREVIEW NOCONSOLE
    #   (b) Parenteses: REPORT FORM (loc_cFrxPath)     PREVIEW NOCONSOLE
    # Dot terminator do & eh opcional (VFP9 aceita `&var.` e `&var<space>`).
    # NOCONSOLE eh opcional (helper injeta NOCONSOLE sempre).
    $reportFormRegex = '^(\s*)REPORT\s+FORM\s+(?:&(\w+)\.?|\((\w+)\))\s+(.+?)(?:\s+NOCONSOLE)?\s*$'
    # Regex para atribuicao: <var> = gc_4c_CaminhoReports + "BASE" ou "BASE.frx"
    # (parenteses forma frequentemente usa "BASE.frx" no valor)
    $atribRegexTemplate = '^\s*{0}\s*=\s*gc_4c_CaminhoReports\s*\+\s*"([^"]+)"\s*$'
    $localRegexTemplate = '^\s*LOCAL\s+{0}\s*$'

    $substituicoes = @{}
    $indexesRemover = @{}
    $bloqueiosVariaveis = @{}  # varName -> $true (evita colisao entre chamadas)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -notmatch $reportFormRegex) { continue }

        $indent  = $Matches[1]
        # $Matches[2] = macro varName (form a); $Matches[3] = parens varName (form b)
        $varName = if ([string]::IsNullOrEmpty($Matches[2])) { $Matches[3] } else { $Matches[2] }
        $sufixo  = $Matches[4].Trim().ToUpper()

        $modo = $null
        if     ($sufixo -match '^PREVIEW$')                { $modo = 'PREVIEW' }
        elseif ($sufixo -match '^TO\s+PRINTER\s+PROMPT$')  { $modo = 'PRINTER_PROMPT' }
        elseif ($sufixo -match '^TO\s+PRINTER$')           { $modo = 'PRINTER' }
        if ($null -eq $modo) { continue }

        # Rastrear ate 8 linhas atras a atribuicao a $varName
        $atribRegex = [string]::Format($atribRegexTemplate, [regex]::Escape($varName))
        $baseNome = $null
        $atribuicaoIdx = -1
        $limInf = [Math]::Max(0, $i - 8)
        for ($j = $i - 1; $j -ge $limInf; $j--) {
            if ($Linhas[$j] -match $atribRegex) {
                # Strip .frx do valor (parenteses form frequentemente inclui: "SigReVis.frx")
                $baseNome = $Matches[1] -replace '(?i)\.frx$', ''
                $atribuicaoIdx = $j
                break
            }
        }
        if ($null -eq $baseNome) { continue }

        # Verificar LOCAL <var> na linha anterior a atribuicao
        $localIdx = -1
        if ($atribuicaoIdx -gt 0) {
            $localRegex = [string]::Format($localRegexTemplate, [regex]::Escape($varName))
            if ($Linhas[$atribuicaoIdx - 1] -match $localRegex) {
                $localIdx = $atribuicaoIdx - 1
            }
        }

        $substituicoes[$i] = [PSCustomObject]@{
            Indent     = $indent
            Base       = $baseNome
            Modo       = $modo
            VarName    = $varName
            AtribIdx   = $atribuicaoIdx
            LocalIdx   = $localIdx
            LinhaOrig  = $linha
        }
        if ($localIdx -ge 0) { $indexesRemover[$localIdx] = $true }
        $indexesRemover[$atribuicaoIdx] = $true
    }

    if ($substituicoes.Count -eq 0) { return $Linhas }

    # Helper ja existe?
    $helperExiste = $false
    foreach ($ln in $Linhas) {
        if ($ln -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+ExecutarReportForm\b') {
            $helperExiste = $true
            break
        }
    }

    # Se ausente, encontrar ponto de insercao: primeira PROCEDURE que contem REPORT FORM
    $helperInsertIdx = -1
    if (-not $helperExiste) {
        $primeiroReportIdx = ($substituicoes.Keys | Sort-Object)[0]
        for ($k = $primeiroReportIdx; $k -ge 0; $k--) {
            if ($Linhas[$k] -match '(?i)^\s*PROCEDURE\s+\w+') {
                $helperInsertIdx = $k
                break
            }
        }
        if ($helperInsertIdx -lt 0) {
            # Sem PROCEDURE anterior - nao seguro injetar
            return $Linhas
        }
    }

    # Bloco do helper canonico (com isolamento de locale + REPORTBEHAVIOR 80 +
    # guard cursor vazio). FRXs legados Fortyus (VFP6/7/8) foram desenhados com
    # SET POINT="." (US) e renderizados em modo REPORTBEHAVIOR 80. Executar no
    # VFP9 default (POINT="," BR + REPORTBEHAVIOR 90) causa overflow visual em
    # campos numericos (asteriscos "*****") mesmo com valores curtos.
    # Guard cursor vazio (par_cCursorDados opcional): evita preview em branco
    # / impressao vazia sem mensagem quando SELECT retorna 0 registros.
    # Origem: Erro28 (asteriscos, 2026-07-07) + Erro30 (cursor vazio, 2026-07-07).
    $helperBloco = @(
        '    *-- ============================================================',
        '    *-- PROCEDURE ExecutarReportForm (Pattern #117)',
        '    *-- Executa REPORT FORM apenas se o FRX existir; caso contrario,',
        '    *-- exibe MostrarErro descritivo com o path faltante.',
        '    *-- Isola SET POINT/SEPARATOR/REPORTBEHAVIOR durante o REPORT FORM',
        '    *-- porque FRXs legados Fortyus (VFP6/7/8) foram desenhados com',
        '    *-- POINT="." + REPORTBEHAVIOR 80. Sem isolamento o modo 90 remede',
        '    *-- fontes em runtime e mostra asteriscos em campos numericos.',
        '    *-- par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"',
        '    *-- par_cCursorDados: opcional. Se informado e cursor estiver vazio,',
        '    *--   mostra MsgAviso e retorna .F. sem abrir preview vazio.',
        '    *-- ============================================================',
        '    PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)',
        '        LOCAL loc_cFRX',
        '        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")',
        '',
        '        IF NOT FILE(loc_cFRX)',
        '            MostrarErro("Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado:" + CHR(13) + ;',
        '                loc_cFRX + CHR(13) + CHR(13) + ;',
        '                "O FRX legado ainda n" + CHR(227) + "o foi portado para o novo sistema.", "Erro")',
        '            RETURN .F.',
        '        ENDIF',
        '',
        '        *-- Guard cursor vazio: evita preview em branco / impressao vazia (Erro30)',
        '        IF VARTYPE(par_cCursorDados) == "C" AND !EMPTY(par_cCursorDados)',
        '            IF !USED(par_cCursorDados) OR RECCOUNT(par_cCursorDados) = 0',
        '                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;',
        '                    "Aten" + CHR(231) + CHR(227) + "o")',
        '                RETURN .F.',
        '            ENDIF',
        '        ENDIF',
        '',
        '        *-- Isolamento de locale + modo de renderizacao (Pattern #117 / Erro28)',
        '        LOCAL loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig',
        '        loc_cPointOrig    = SET("POINT")',
        '        loc_cSepOrig      = SET("SEPARATOR")',
        '        loc_nBehaviorOrig = SET("REPORTBEHAVIOR")',
        '        SET POINT TO "."',
        '        SET SEPARATOR TO ","',
        '        SET REPORTBEHAVIOR 80',
        '',
        '        DO CASE',
        '            CASE par_cModo == "PREVIEW"',
        '                REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE',
        '            CASE par_cModo == "PRINTER_PROMPT"',
        '                REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE',
        '            CASE par_cModo == "PRINTER"',
        '                REPORT FORM (loc_cFRX) TO PRINTER NOCONSOLE',
        '        ENDCASE',
        '',
        '        SET POINT TO (loc_cPointOrig)',
        '        SET SEPARATOR TO (loc_cSepOrig)',
        '        SET REPORTBEHAVIOR (loc_nBehaviorOrig)',
        '',
        '        *-- Restaurar menu (Erro63): REPORT FORM PREVIEW abre toolbar propria',
        '        *-- que corrompe cache visual do _MSYSMENU. Sem RELEASE + Criar aqui,',
        '        *-- popups renderizam encolhidos apos preview fechar. Mesmo fix do',
        '        *-- FormBase.Destroy (Erro58) precisa rodar no path REPORT PREVIEW.',
        '        TRY',
        '            SET SYSMENU TO DEFAULT',
        '            RELEASE POPUP popArquivo, popCadastros, popMovimentos, popRelatorios, popFerramentas, popAjuda',
        '            CriarMenuPrincipal()',
        '        CATCH',
        '            *-- CriarMenuPrincipal fora do escopo (teste automatizado) - silencioso',
        '        ENDTRY',
        '',
        '        RETURN .T.',
        '    ENDPROC',
        ''
    )

    # Mapa idxLinha -> nova linha (chamada helper)
    $substituicoesPorIdx = @{}
    foreach ($idx in $substituicoes.Keys) {
        $info = $substituicoes[$idx]
        $substituicoesPorIdx[[int]$idx] = "$($info.Indent)THIS.ExecutarReportForm(""$($info.Base)"", ""$($info.Modo)"")"
    }

    # Reconstruir array de linhas
    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if (-not $helperExiste -and $i -eq $helperInsertIdx) {
            foreach ($hl in $helperBloco) { [void]$resultado.Add($hl) }
        }
        if ($substituicoesPorIdx.ContainsKey($i)) {
            [void]$resultado.Add($substituicoesPorIdx[$i])
            continue
        }
        if ($indexesRemover.ContainsKey($i)) {
            continue
        }
        [void]$resultado.Add($Linhas[$i])
    }

    # Registrar correcoes
    foreach ($idx in $substituicoes.Keys) {
        $info = $substituicoes[$idx]
        $sufixoLegivel = switch ($info.Modo) {
            'PREVIEW'        { 'PREVIEW' }
            'PRINTER_PROMPT' { 'TO PRINTER PROMPT' }
            'PRINTER'        { 'TO PRINTER' }
        }
        Add-Correcao -Tipo "REPORT-FORM-SEM-GUARD" -Linha ($idx + 1) `
            -Original "REPORT FORM &$($info.VarName). $sufixoLegivel NOCONSOLE" `
            -Corrigido "THIS.ExecutarReportForm(""$($info.Base)"", ""$($info.Modo)"")" `
            -Descricao "Pattern #117: REPORT FORM macro sem guard IF FILE() substituido por helper canonico. Sem guard, FRX legado nao portado estoura runtime 'File does not exist' sem indicar qual arquivo."
    }
    if (-not $helperExiste) {
        Add-Correcao -Tipo "REPORT-FORM-HELPER-INJETADO" -Linha ($helperInsertIdx + 1) `
            -Original "(helper ExecutarReportForm ausente)" `
            -Corrigido "PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo)" `
            -Descricao "Pattern #117: helper ExecutarReportForm injetado antes da primeira procedure que emite REPORT FORM."
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #118: Corrigir-SelectLocalVarSemMPrefix
# Detecta blocos SELECT VFP local (SELECT ... FROM cursor ... INTO CURSOR ...
# READWRITE) e prefixa `loc_c\w+` com `m.` onde nao ja qualificado por table
# alias (crXxx.) ou ja com `m.`.
#
# VFP name resolution: identificador solto em SELECT/GROUP BY/IIF/SUM/WHERE
# tenta primeiro COLUNA de tabela do FROM, depois memory variable. Sem `m.`,
# runtime estoura "SQL: Column 'LOC_CXXX' is not found".
#
# Escopo: SOMENTE blocos SELECT-INTO-CURSOR (VFP local). NAO afeta SQLEXEC
# (SQL Server, onde vars sao embutidas via EscaparSQL).
#
# Deteccao de bloco:
#   - Inicio: linha comeca com `SELECT ` (case-insensitive), fora de string
#   - Fim: linha contem `INTO CURSOR` (com ou sem READWRITE)
#   - Continuacao: SELECTs multi-linha usam `;` como line terminator VFP
#
# Prefixo: para cada palavra matching `\bloc_c\w+\b` na linha:
#   - Se ja prefixado com `m.` -> pular
#   - Se ja qualificado com `<alias>.<loc_c...>` (alias.<x>) -> pular
#   - Senao -> prefixar com `m.` (idempotente em segunda passada)
#
# Origem: Erro30-b (2026-07-07, sigrevtoBO.prg PrepararDados linhas 239-283).
#==============================================================================
function Corrigir-SelectLocalVarSemMPrefix {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # FASE 1: identificar blocos SELECT-INTO-CURSOR completos (lookahead).
    # Marca linhas $i..$j onde $i abre um SELECT SQL e $j contem INTO CURSOR.
    # CRITERIO estrito para distinguir SQL SELECT de work-area SELECT:
    #   SQL SELECT deve conter na 1a linha um dos: `*`, virgula, `TOP`, `FROM`, OU
    #   terminar com `;` (multi-linha).
    #   Alem disso, o bloco deve conter `INTO CURSOR` em ate 40 linhas apos start.
    # Work-area SELECT (skip): `SELECT alias` sozinho na linha, sem `,`/`FROM`/`;`/`*`.
    $regexSelectStart = '^\s*SELECT\s+'
    $regexSqlHint     = '(?i)^\s*SELECT\s+(?:\*|TOP\s|DISTINCT\s|.+?,|.+?\bFROM\b)'
    $regexMultiLine   = ';\s*(&&.*)?$'
    $regexIntoCursor  = '(?i)\bINTO\s+CURSOR\b'
    # Variavel loc_cXxx nao precedida por `m.` ou `<alias>.`
    $regexVarLoc = '(?<![\w.])loc_c\w+(?![\w])'
    # Controle de fluxo dentro do bloco (nao aplicar prefixo)
    $regexControleFluxo = '(?i)^\s*(LOCAL|IF|ELSE|ENDIF|FOR |ENDFOR|DO |ENDDO|CASE|ENDCASE|OTHERWISE|WHILE|ENDWHILE|SCAN|ENDSCAN|TRY|CATCH|ENDTRY|RETURN|SET\s|USE\s|SQLEXEC\()'

    $blocosSelect = @{}  # idxLinha -> $true se dentro de bloco valido

    $i = 0
    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]
        if ($linha -match $regexSelectStart) {
            # A linha inicial deve parecer SQL (tem `,`, `FROM`, `*`, ou continuacao `;`)
            $ehSqlSelect = ($linha -match $regexSqlHint) -or ($linha -match $regexMultiLine)
            if ($ehSqlSelect) {
                # Procura INTO CURSOR nas proximas 40 linhas
                $intoIdx = -1
                $maxLook = [Math]::Min($Linhas.Count, $i + 40)
                for ($j = $i; $j -lt $maxLook; $j++) {
                    if ($Linhas[$j] -match $regexIntoCursor) {
                        $intoIdx = $j
                        break
                    }
                    # Corta bloco cedo se encontrar linha sem continuacao `;` e sem FROM/GROUP/etc
                    # (bloco SQL SELECT quebra imediatamente)
                    if ($j -gt $i -and $Linhas[$j] -notmatch $regexMultiLine -and $Linhas[$j] -notmatch $regexIntoCursor) {
                        # Ultima linha do bloco sem INTO CURSOR: nao eh SELECT-INTO-CURSOR
                        break
                    }
                }
                if ($intoIdx -ge 0) {
                    # Marca todo o bloco $i..$intoIdx como candidato ao prefixo
                    for ($k = $i; $k -le $intoIdx; $k++) {
                        $blocosSelect[$k] = $true
                    }
                    $i = $intoIdx + 1
                    continue
                }
            }
        }
        $i++
    }

    if ($blocosSelect.Count -eq 0) { return $Linhas }

    # FASE 2 DESABILITADA (Erro33 2026-07-08 refinement 2): a normalizacao de
    # alias -> memvar conflitava com o padrao REPORT onde alias PRECISA ser
    # diferente do memvar (nome esperado pelo FRX legado, ex: `loc_cMoeda AS
    # lcMoeda`). Reverter alias -> memvar quebrava o binding do FRX.
    # Regra atualizada: NAO renomear aliases automaticamente. O caller (prompt
    # ou revisao manual) decide o alias correto conforme contexto:
    #   - REPORT com FRX legado: `<memvar_novo> AS <coluna_do_legado>`
    #   - GROUP BY sobre memvar: usar o ALIAS (nome escolhido) â€” resolve unambiguamente
    #   - Nao-REPORT / sem GROUP BY: qualquer alias OK
    # Bugs originarios: Erro31 (alias arbitrario causava GROUP BY fail) â€” fix
    # canonico e usar `GROUP BY <alias>` em vez de `GROUP BY <memvar>`.
    # Erro33 (alias == memvar em SELECT list quebrava FRX) â€” fix canonico e
    # alinhar alias ao nome esperado pelo FRX.
    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        [void]$resultado.Add($Linhas[$i])
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #119: Corrigir-FormatarDataSQLDatetime
# Detecta chamadas `FormatarDataSQL(DATETIME())` e substitui por literal
# "GETDATE(), " (fragmento SQL Server) â€” a funcao FormatarDataSQL historicamente
# checava `VARTYPE(pdData) != "D"` e retornava "NULL" quando recebia DATETIME
# (tipo T). Isso quebrava INSERT em LogAuditoria.DataHora (NOT NULL) â€” Erro35
# 2026-07-08 no relatorio "Log de Acessos" (SigReAacBO.RegistrarAuditoria).
# GETDATE() eh a funcao SQL Server nativa avaliada server-side, padrao canonico
# do BusinessBase.RegistrarAuditoria (classes/businessbase.prg:267).
# Escopo: BOs REPORT que sobrescrevem RegistrarAuditoria com auditoria custom.
# 4 BOs afetados na descoberta (SigReAacBO, SIGREDESBO, SigReDdpBO, sigredocBO).
# Complementa: melhora sistemica em FormatarDataSQL (utils/functions.prg) para
# aceitar tipos D e T e produzir 'YYYY-MM-DD HH:MM:SS' para T.
# Origem: Erro35 (2026-07-08).
#==============================================================================
function Corrigir-FormatarDataSQLDatetime {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Padrao: FormatarDataSQL(DATETIME()) (com variacoes de espacamento)
    $regex = '(?i)FormatarDataSQL\s*\(\s*DATETIME\s*\(\s*\)\s*\)'

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match $regex) {
            $novaLinha = [regex]::Replace($linha, $regex, "GETDATE()")
            Add-Correcao -Tipo "FORMATARDATASQL-DATETIME" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #119: FormatarDataSQL(DATETIME()) retorna 'NULL' (bug historico: filtro VARTYPE=='D' rejeitava tipo T). Substituido por GETDATE() (funcao SQL Server avaliada server-side, padrao canonico BusinessBase.RegistrarAuditoria). Origem Erro35 (2026-07-08)."
            $linha = $novaLinha
        }
        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #120: Corrigir-MacroMPrefixQuebrado
# Detecta o anti-pattern `&m.<var>.` gerado por Pattern #118 aplicando `m.`
# indiscriminadamente. Dentro do macro operator `&`, o `.` termina o nome â€”
# `&m.loc_cWhere.` tenta expandir a variavel `m` (nao existe) â†’ VFP9 erro 10
# "Syntax error." aborta o SELECT/REPORT. A regra `m.` do Pattern #118 vale
# APENAS para refs normais (SELECT list, WHERE column ops, function args,
# GROUP BY), NUNCA dentro de macro `&`.
# Substituicao: `&m.` -> `&` (safe global replace â€” `&m.` NUNCA eh construcao
# valida em VFP9; o unico "m." legitimo eh prefixo de escopo memvar em refs
# normais, e essa forma nao aparece com `&` na frente).
# Idempotente. Complementa Pattern #118 excluindo macros do escopo do fix.
# Origem: Erro37 (2026-07-14) â€” SIGREADSBO.PrepararDados linha 492
# (WHERE &m.loc_cWhere1.). Varredura global: 13 ocorrencias em 8 arquivos.
#==============================================================================
function Corrigir-MacroMPrefixQuebrado {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # &m. sempre indica macro quebrada em VFP9. Padrao: & (literal), m (literal), . (literal)
    # Nao pode aparecer em codigo VFP valido.
    $regex = '&m\.'

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match $regex) {
            $novaLinha = [regex]::Replace($linha, $regex, '&')
            Add-Correcao -Tipo "MACRO-M-PREFIX-QUEBRADO" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #120: `&m.<var>.` eh macro quebrada â€” VFP9 le o nome do macro ate o primeiro `.`, entao `&m.` tenta expandir variavel `m` (nao existe) e estoura Erro 10 'Syntax error.'. A regra `m.` do Pattern #118 vale APENAS para refs normais dentro de SELECT VFP local, NUNCA dentro de macro `&`. Substituido por `&<var>.` (sem prefixo m.). Origem Erro37 (2026-07-14, SIGREADSBO)."
            $linha = $novaLinha
        }
        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #121: Corrigir-GridColumnCheckboxSparse
# Detecta blocos WITH ... Column1 (ou Column2, etc) que contem
# `CurrentControl = "Check1"` mas NAO contem `Sparse = .F.` â€” injeta a linha.
# Default VFP9 eh Sparse=.T., que renderiza o CurrentControl (CheckBox)
# APENAS na linha corrente do grid â€” outras linhas mostram valor bruto (0/1)
# como texto plano, quebrando UX de checkbox column.
# Padrao canonico: Formsigrepes.prg:3095-3104.
# Origem: Erro41 (2026-07-14) â€” FormSIGREADS grd_4c_TipoOps + grd_4c_Grupos.
# Idempotente: nao afeta blocos que ja tem Sparse (=.F. ou =.T.).
#==============================================================================
function Corrigir-GridColumnCheckboxSparse {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $resultado = New-Object System.Collections.ArrayList
    $i = 0
    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]

        # Detecta inicio de bloco WITH ... .ColumnN (case-insensitive)
        if ($linha -match '^\s*WITH\s+.+\.Column\d+\s*$') {
            # Coletar bloco ate ENDWITH
            $blocoLinhas = New-Object System.Collections.ArrayList
            [void]$blocoLinhas.Add($linha)
            $j = $i + 1
            $temCurrentControlCheck1 = $false
            $temSparse = $false
            $temAddObjectCheck1 = $false
            $idxAddObjectCheck1 = -1
            $indentBloco = ''
            if ($linha -match '^(\s+)') { $indentBloco = $Matches[1] }

            while ($j -lt $Linhas.Count) {
                $l = $Linhas[$j]
                [void]$blocoLinhas.Add($l)
                if ($l -match '^\s*ENDWITH\s*$') { break }
                if ($l -match '(?i)CurrentControl\s*=\s*[''"]Check1[''"]') { $temCurrentControlCheck1 = $true }
                if ($l -match '(?i)\.Sparse\s*=\s*') { $temSparse = $true }
                if ($l -match '(?i)\.AddObject\s*\(\s*[''"]Check1[''"]\s*,\s*[''"]CheckBox[''"]\s*\)') {
                    $temAddObjectCheck1 = $true
                    $idxAddObjectCheck1 = $blocoLinhas.Count - 1
                }
                $j++
            }

            # Se e bloco Column CheckBox sem Sparse: injetar
            if ($temCurrentControlCheck1 -and -not $temSparse -and $temAddObjectCheck1) {
                # Determinar indent interno (linha apos WITH)
                $indentInterno = $indentBloco + '    '
                if ($blocoLinhas.Count -ge 2) {
                    $linha1 = $blocoLinhas[1]
                    if ($linha1 -match '^(\s+)') { $indentInterno = $Matches[1] }
                }
                # Inserir Sparse=.F. ANTES do AddObject("Check1", ...)
                $linhaNova = $indentInterno + '.Sparse    = .F.'
                $blocoLinhas.Insert($idxAddObjectCheck1, $linhaNova)

                Add-Correcao -Tipo "GRID-CHECKBOX-SPARSE" -Linha ($i + 1) `
                    -Original "Column CheckBox sem .Sparse = .F." `
                    -Corrigido ".Sparse = .F. injetado antes de AddObject Check1" `
                    -Descricao "Pattern 121: Grid Column com CurrentControl=Check1 sem .Sparse=.F. renderiza CheckBox APENAS na linha corrente (default VFP9 Sparse=.T.); outras linhas mostram valor bruto (0/1) como texto plano. Usuario NAO consegue clicar checkboxes das demais linhas. Injetado .Sparse=.F. antes de AddObject Check1. Padrao canonico Formsigrepes.prg linhas 3095-3104. Origem Erro41 (2026-07-14 FormSIGREADS)."
            }

            # Emitir bloco (modificado ou nao)
            foreach ($bl in $blocoLinhas) { [void]$resultado.Add($bl) }
            $i = $j + 1
        } else {
            [void]$resultado.Add($linha)
            $i++
        }
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #122: Corrigir-BtnReportGuardEmptyMsgErro
# Detecta em forms REPORT o padrao:
#   MsgErro(THIS.this_oRelatorio.this_cMensagemErro, ...)      <- property variant
#   MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), ...)     <- method variant
# Wrap com guard `IF !EMPTY(<expr>) / MsgErro / ENDIF` (nested-IF style).
# Motivo: o helper canonico ExecutarReportForm (Pattern #117) exibe seu proprio
# MsgAviso quando cursor vazio ou FRX ausente e retorna .F. sem setar
# cMensagemErro â€” sem guard, MsgErro("") mostra modal com titulo "Relatorio" e
# corpo VAZIO em sequencia (Erro40, 2026-07-14 FormSIGREADS + Erro48, 2026-07-17
# FormSigReAni). Nested-IF eh SEGURO com ELSE branches (RegistrarAuditoria em
# sucesso) â€” a variante antiga `AND !EMPTY(...)` na condicao do IF externo
# quebrava semantica quando havia ELSE.
# Idempotente: skip se linha imediatamente anterior a MsgErro ja tem IF !EMPTY
# com mesma expressao, OU se IF externo ja tem AND !EMPTY (retrocompat).
#==============================================================================
function Corrigir-BtnReportGuardEmptyMsgErro {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex para detectar MsgErro(THIS.this_oRelatorio.<msg-source>, ...)
    # Captura: (1) indent, (2) fonte da mensagem (this_cMensagemErro OR ObterMensagemErro())
    $rxMsgErro = '(?i)^(\s*)MsgErro\s*\(\s*THIS\.this_oRelatorio\.(this_cMensagemErro|ObterMensagemErro\(\))'

    $resultado = New-Object System.Collections.ArrayList
    $i = 0

    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]

        if ($linha -match $rxMsgErro) {
            $indent = $Matches[1]
            $exprMsg = 'THIS.this_oRelatorio.' + $Matches[2]

            # Idempotencia: linha anterior ja tem IF !EMPTY com a mesma expr?
            $jaGuardado = $false
            if ($resultado.Count -gt 0) {
                $lnAnt = [string]$resultado[$resultado.Count - 1]
                $exprEscape = [regex]::Escape($exprMsg)
                if ($lnAnt -match ('(?i)IF\s+!\s*EMPTY\s*\(\s*' + $exprEscape + '\s*\)')) {
                    $jaGuardado = $true
                }
            }

            # Idempotencia retrocompat: IF externo (walk back) ja tem AND !EMPTY?
            if (-not $jaGuardado) {
                $k = $resultado.Count - 1
                while ($k -ge 0 -and $k -ge $resultado.Count - 6) {
                    $lnBack = [string]$resultado[$k]
                    if ($lnBack -match '(?i)AND\s+!\s*EMPTY\s*\(\s*THIS\.this_oRelatorio\.(this_cMensagemErro|ObterMensagemErro\(\))') {
                        $jaGuardado = $true
                        break
                    }
                    if ($lnBack -match '(?i)^\s*IF\s+') { break }
                    $k--
                }
            }

            if ($jaGuardado) {
                [void]$resultado.Add($linha)
                $i++
                continue
            }

            # Descobrir extensao do bloco MsgErro (single-line ou continuation com ;)
            $blocoMsgErro = @($linha)
            $j = $i
            while ($j -lt $Linhas.Count - 1 -and $Linhas[$j] -match ';\s*$') {
                $j++
                $blocoMsgErro += $Linhas[$j]
            }

            # Injetar guard nested-IF (mais seguro que AND !EMPTY â€” funciona com ELSE)
            [void]$resultado.Add($indent + 'IF !EMPTY(' + $exprMsg + ')')
            foreach ($ln in $blocoMsgErro) { [void]$resultado.Add($ln) }
            [void]$resultado.Add($indent + 'ENDIF')

            Add-Correcao -Tipo "BTN-REPORT-EMPTY-MSGERRO-GUARD" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido ("IF !EMPTY(" + $exprMsg + ") / MsgErro / ENDIF") `
                -Descricao "Pattern 122 (v2): MsgErro(<msg-source>, ...) em BtnVisualizarClick/BtnImprimirClick sem guard EMPTY. Helper ExecutarReportForm (Pattern 117) mostra MsgAviso proprio quando cursor vazio/FRX ausente e retorna .F. sem cMensagemErro, causando SEGUNDO modal com titulo Relatorio e corpo VAZIO. Wrap com nested IF !EMPTY (seguro com ELSE branches). Cobre variantes this_cMensagemErro (property) e ObterMensagemErro() (method). Origens: Erro40 (2026-07-14 FormSIGREADS) + Erro48 (2026-07-17 FormSigReAni)."

            $i = $j + 1
            continue
        }

        [void]$resultado.Add($linha)
        $i++
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #124: Corrigir-ReportFormToPrintTypo
# Corrige o typo `TO PRINT` -> `TO PRINTER` em REPORT FORM. `TO PRINT` NAO eh
# sintaxe valida do VFP9 (correto eh `TO PRINTER [PROMPT]`). Deve rodar ANTES
# dos Patterns #117 e #123 para normalizar a sintaxe antes das transformacoes
# via helper. Idempotente (nao afeta `TO PRINTER` ja correto).
# Origem: sweep 2026-07-14 detectou 48 linhas com o typo.
#==============================================================================
function Corrigir-ReportFormToPrintTypo {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex 1: REPORT FORM ... TO PRINT [PROMPT] [NOCONSOLE] (mesma linha)
    # Case-insensitive. \b garante word boundary (evita match em PRINTER ja correto).
    $rx = '(?i)(REPORT\s+FORM\s+.+?\s+TO\s+)PRINT(\b(?!ER))'
    # Regex 2: linha de continuacao (REPORT FORM ... ;\n    TO PRINT ...)
    # Match apenas quando linha comeca (whitespace) + TO PRINT â€” evita false positive
    # em strings literais que contem "TO PRINT" (nao comecam na linha).
    $rxCont = '(?i)^(\s*TO\s+)PRINT(\b(?!ER))'

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match $rx) {
            $novaLinha = [regex]::Replace($linha, $rx, '${1}PRINTER${2}')
            Add-Correcao -Tipo "REPORT-FORM-TO-PRINT-TYPO" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern 124: REPORT FORM ... TO PRINT nao eh sintaxe valida do VFP9; correto eh TO PRINTER [PROMPT]. Typo comum em BOs migrados. Substituido TO PRINT -> TO PRINTER preservando PROMPT/NOCONSOLE. Idempotente."
            $linha = $novaLinha
        }
        elseif ($linha -match $rxCont) {
            # Continuacao de linha; verificar se linha anterior tem REPORT FORM com `;`
            $ehContReport = $false
            if ($resultado.Count -gt 0) {
                $lnAnt = [string]$resultado[$resultado.Count - 1]
                if ($lnAnt -match '(?i)REPORT\s+FORM\s+.+;\s*$') {
                    $ehContReport = $true
                }
            }
            if ($ehContReport) {
                $novaLinha = [regex]::Replace($linha, $rxCont, '${1}PRINTER${2}')
                Add-Correcao -Tipo "REPORT-FORM-TO-PRINT-TYPO" -Linha ($i + 1) `
                    -Original $linha.Trim() `
                    -Corrigido $novaLinha.Trim() `
                    -Descricao "Pattern 124 (continuacao): TO PRINT em linha de continuacao apos REPORT FORM ... ;. Corrigido para TO PRINTER preservando PROMPT/NOCONSOLE."
                $linha = $novaLinha
            }
        }
        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #123: Corrigir-ReportFormConcatInline
# Estende o Pattern #117 para a forma inline concat:
#   REPORT FORM (gc_4c_CaminhoReports + "BASE") PREVIEW NOCONSOLE
#   REPORT FORM (gc_4c_CaminhoReports + "BASE.frx") TO PRINTER PROMPT NOCONSOLE
# Pattern #117 nao pega essa variacao porque so aceita `(<var>)` ou `&<var>.`
# (variavel simples). Como 90+ BOs REPORT migrados usam a forma inline concat,
# vale um pattern dedicado que injeta o helper ExecutarReportForm quando ausente
# e substitui cada chamada por `THIS.ExecutarReportForm("BASE", "MODO")`.
# Idempotente. Helper canonico eh identico ao Pattern #117.
# Origem: sweep de 2026-07-14 apos Erro38 (SIGREADS FRX ausente) mostrou 90 BOs
# com essa forma nao coberta.
#==============================================================================
function Corrigir-ReportFormConcatInline {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex captura:
    #   Grupo 1: indent
    #   Grupo 2: BASE (com ou sem .frx)
    #   Grupo 3: SUFIXO (PREVIEW | TO PRINTER PROMPT | TO PRINTER)
    # NOCONSOLE eh opcional; strip .frx eh feito depois.
    $rx = '^(\s*)REPORT\s+FORM\s+\(\s*gc_4c_CaminhoReports\s*\+\s*"([^"]+)"\s*\)\s+(PREVIEW|TO\s+PRINTER\s+PROMPT|TO\s+PRINTER)(?:\s+NOCONSOLE)?\s*$'

    $substituicoes = @{}

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -notmatch $rx) { continue }

        $indent  = $Matches[1]
        $baseRaw = $Matches[2]
        $sufixo  = $Matches[3].Trim().ToUpper()

        $baseNome = $baseRaw -replace '(?i)\.frx$', ''

        $modo = $null
        if     ($sufixo -match '^PREVIEW$')                { $modo = 'PREVIEW' }
        elseif ($sufixo -match '^TO\s+PRINTER\s+PROMPT$')  { $modo = 'PRINTER_PROMPT' }
        elseif ($sufixo -match '^TO\s+PRINTER$')           { $modo = 'PRINTER' }
        if ($null -eq $modo) { continue }

        $substituicoes[$i] = [PSCustomObject]@{
            Indent    = $indent
            Base      = $baseNome
            Modo      = $modo
            LinhaOrig = $linha
        }
    }

    if ($substituicoes.Count -eq 0) { return $Linhas }

    # Verificar se helper ja existe
    $helperExiste = $false
    foreach ($ln in $Linhas) {
        if ($ln -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+ExecutarReportForm\b') {
            $helperExiste = $true
            break
        }
    }

    # Ponto de injecao: primeira PROCEDURE que emite REPORT FORM
    $helperInsertIdx = -1
    if (-not $helperExiste) {
        $primeiroReportIdx = ($substituicoes.Keys | Sort-Object)[0]
        for ($k = $primeiroReportIdx; $k -ge 0; $k--) {
            if ($Linhas[$k] -match '(?i)^\s*PROCEDURE\s+\w+') {
                $helperInsertIdx = $k
                break
            }
        }
        if ($helperInsertIdx -lt 0) { return $Linhas }
    }

    # Bloco helper canonico (identico ao Pattern #117)
    $helperBloco = @(
        '    *-- ============================================================',
        '    *-- PROCEDURE ExecutarReportForm (Pattern #117 / #123)',
        '    *-- Executa REPORT FORM apenas se o FRX existir; caso contrario,',
        '    *-- exibe MostrarErro descritivo com o path faltante.',
        '    *-- Isola SET POINT/SEPARATOR/REPORTBEHAVIOR durante o REPORT FORM',
        '    *-- porque FRXs legados Fortyus (VFP6/7/8) foram desenhados com',
        '    *-- POINT="." + REPORTBEHAVIOR 80. Sem isolamento o modo 90 remede',
        '    *-- fontes em runtime e mostra asteriscos em campos numericos.',
        '    *-- par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"',
        '    *-- par_cCursorDados: opcional. Se informado e cursor estiver vazio,',
        '    *--   mostra MsgAviso e retorna .F. sem abrir preview vazio.',
        '    *-- ============================================================',
        '    PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)',
        '        LOCAL loc_cFRX',
        '        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")',
        '',
        '        IF NOT FILE(loc_cFRX)',
        '            MostrarErro("Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado:" + CHR(13) + ;',
        '                loc_cFRX + CHR(13) + CHR(13) + ;',
        '                "O FRX legado ainda n" + CHR(227) + "o foi portado para o novo sistema.", "Erro")',
        '            RETURN .F.',
        '        ENDIF',
        '',
        '        *-- Guard cursor vazio: evita preview em branco / impressao vazia (Erro30)',
        '        IF VARTYPE(par_cCursorDados) == "C" AND !EMPTY(par_cCursorDados)',
        '            IF !USED(par_cCursorDados) OR RECCOUNT(par_cCursorDados) = 0',
        '                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;',
        '                    "Aten" + CHR(231) + CHR(227) + "o")',
        '                RETURN .F.',
        '            ENDIF',
        '        ENDIF',
        '',
        '        *-- Isolamento de locale + modo de renderizacao (Erro28)',
        '        LOCAL loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig',
        '        loc_cPointOrig    = SET("POINT")',
        '        loc_cSepOrig      = SET("SEPARATOR")',
        '        loc_nBehaviorOrig = SET("REPORTBEHAVIOR")',
        '        SET POINT TO "."',
        '        SET SEPARATOR TO ","',
        '        SET REPORTBEHAVIOR 80',
        '',
        '        DO CASE',
        '            CASE par_cModo == "PREVIEW"',
        '                REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE',
        '            CASE par_cModo == "PRINTER_PROMPT"',
        '                REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE',
        '            CASE par_cModo == "PRINTER"',
        '                REPORT FORM (loc_cFRX) TO PRINTER NOCONSOLE',
        '        ENDCASE',
        '',
        '        SET POINT TO (loc_cPointOrig)',
        '        SET SEPARATOR TO (loc_cSepOrig)',
        '        SET REPORTBEHAVIOR (loc_nBehaviorOrig)',
        '',
        '        *-- Restaurar menu (Erro63): REPORT FORM PREVIEW abre toolbar propria',
        '        *-- que corrompe cache visual do _MSYSMENU. Sem RELEASE + Criar aqui,',
        '        *-- popups renderizam encolhidos apos preview fechar. Mesmo fix do',
        '        *-- FormBase.Destroy (Erro58) precisa rodar no path REPORT PREVIEW.',
        '        TRY',
        '            SET SYSMENU TO DEFAULT',
        '            RELEASE POPUP popArquivo, popCadastros, popMovimentos, popRelatorios, popFerramentas, popAjuda',
        '            CriarMenuPrincipal()',
        '        CATCH',
        '            *-- CriarMenuPrincipal fora do escopo (teste automatizado) - silencioso',
        '        ENDTRY',
        '',
        '        RETURN .T.',
        '    ENDPROC',
        ''
    )

    # Mapa idxLinha -> nova linha (chamada helper)
    $substituicoesPorIdx = @{}
    foreach ($idx in $substituicoes.Keys) {
        $info = $substituicoes[$idx]
        $substituicoesPorIdx[[int]$idx] = "$($info.Indent)THIS.ExecutarReportForm(""$($info.Base)"", ""$($info.Modo)"")"
    }

    # Reconstruir array de linhas
    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if (-not $helperExiste -and $i -eq $helperInsertIdx) {
            foreach ($hl in $helperBloco) { [void]$resultado.Add($hl) }
        }
        if ($substituicoesPorIdx.ContainsKey($i)) {
            [void]$resultado.Add($substituicoesPorIdx[$i])
            continue
        }
        [void]$resultado.Add($Linhas[$i])
    }

    # Registrar correcoes
    foreach ($idx in $substituicoes.Keys) {
        $info = $substituicoes[$idx]
        Add-Correcao -Tipo "REPORT-FORM-CONCAT-INLINE" -Linha ($idx + 1) `
            -Original $info.LinhaOrig.Trim() `
            -Corrigido ("THIS.ExecutarReportForm(""" + $info.Base + """, """ + $info.Modo + """)") `
            -Descricao "Pattern 123: REPORT FORM (gc_4c_CaminhoReports + BASE) inline substituido por helper canonico THIS.ExecutarReportForm. Sem helper, FRX ausente estoura runtime File does not exist sem indicar arquivo; FRXs legados renderizam asteriscos em campos numericos no VFP9 default (REPORTBEHAVIOR 90 + POINT BR); cursor vazio abre preview em branco. Origem sweep 2026-07-14 (extensao do Pattern 117 para forma inline concat)."
    }
    if (-not $helperExiste) {
        Add-Correcao -Tipo "REPORT-FORM-HELPER-INJETADO" -Linha ($helperInsertIdx + 1) `
            -Original "(helper ExecutarReportForm ausente)" `
            -Corrigido "PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)" `
            -Descricao "Pattern 123: helper ExecutarReportForm injetado antes da primeira procedure que emite REPORT FORM (forma inline concat)."
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #125: Corrigir-SigCdEmpColunasInvalidas
# Bug: SigCdEmp tem colunas `Cemps` (char(3), codigo empresa) e `Razas` (char(40),
# razao social). Migracao inventa `Emps`/`emps` e `NComps`/`nemp` (nao existem)
# por analogia com SigCdBal.Emps ou com nomes de TextBox (`Get_Empresa`).
# Runtime: `[SQL Server]Nome de coluna 'Emps' invalido` ao digitar codigo empresa.
#
# CUIDADO: `SigCdBal.emps` e `SigIvTrh.emps` EXISTEM legitimamente.
# Regra so aplica quando FROM/2o arg de FormBuscaAuxiliar eh `SigCdEmp`.
#
# Fase 1: identificar cursores populados de SigCdEmp
#   (SELECT ... FROM SigCdEmp + destino nas 3 linhas seguintes,
#    ou CREATEOBJECT("FormBuscaAuxiliar", ..., "SigCdEmp", <cursor>, ...))
# Fase 2: substituir tokens Emps/NComps/emps/nemp por Cemps/Razas/cemps/razas
#   preservando case:
#   (a) linhas com SigCdEmp E token quebrado (SELECT/WHERE/JOIN)
#   (b) mAddColuna/CREATEOBJECT filter col dentro de bloco AbrirBusca* SigCdEmp
#   (c) refs <cursor>.emps/.nemp/.NComps para cursores identificados na Fase 1
#
# Origem: Erro44 (2026-07-16, FormSigReAiv.prg + FormSIGREHCP.prg).
# Idempotente.
#==============================================================================
function Corrigir-SigCdEmpColunasInvalidas {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Fase 1: identificar cursores derivados de SigCdEmp
    $cursoresEmp = @{}  # cursorName (case-insensitive) -> $true
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        # SQLEXEC: SELECT ... FROM SigCdEmp ... "cursor_X"
        if ($linha -match '(?i)FROM\s+SigCdEmp\b') {
            for ($j = $i; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)"(cursor_\w+)"\s*\)') {
                    $cursoresEmp[$Matches[1].ToLower()] = $true
                    break
                }
            }
        }
        # FormBuscaAuxiliar: CREATEOBJECT("FormBuscaAuxiliar", ..., "SigCdEmp", <cursor>, ...)
        if ($linha -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
            for ($j = $i; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)"SigCdEmp"\s*,\s*"(cursor_\w+)"') {
                    $cursoresEmp[$Matches[1].ToLower()] = $true
                    break
                }
                if ($Linhas[$j] -match '(?i)"SigCdEmp"\s*,\s*(\w+)') {
                    $cursorArg = $Matches[1]
                    if ($cursorArg -match '(?i)^loc_') {
                        # Var: buscar atribuicao anterior na PROCEDURE
                        for ($k = $j; $k -ge [Math]::Max(0, $j - 30); $k--) {
                            if ($Linhas[$k] -match "(?i)$cursorArg\s*=\s*`"(cursor_\w+)`"") {
                                $cursoresEmp[$Matches[1].ToLower()] = $true
                                break
                            }
                        }
                    }
                    break
                }
            }
        }
    }

    # ScriptBlock helper de substituicao case-preserving (inline para evitar scope)
    # GUARD Erro110 (2026-08-12): `(?<!\.)` negative lookbehind evita substituir
    # `<alias>.emps` quando o alias esta bound a tabela DIFERENTE de SigCdEmp
    # (ex: `SigMvCab a` -> `a.emps` eh CORRETO, nao trocar por a.cemps).
    # Regressao anterior: Erro108 fix `a.cemps` -> `a.emps` foi revertido por
    # esta funcao quando a linha tinha SigCdEmp + "emps" (mesmo em outro alias).
    # Case (c) mais abaixo trata `<cursor>.emps` corretamente via cursor tracking.
    $substituirTokens = {
        param([string]$Texto)
        # Order: NComps/ncomps/DEmps antes de nemp/Emps para evitar sobreposicao acidental
        $r = $Texto
        $r = $r -creplace '(?<!\.)\bNCOMPS\b', 'RAZAS'
        $r = $r -creplace '(?<!\.)\bNComps\b', 'Razas'
        $r = $r -creplace '(?<!\.)\bncomps\b', 'razas'
        $r = $r -creplace '(?<!\.)\bNEMP\b',   'RAZAS'
        $r = $r -creplace '(?<!\.)\bNemp\b',   'Razas'
        $r = $r -creplace '(?<!\.)\bnemp\b',   'razas'
        $r = $r -creplace '(?<!\.)\bDEMPS\b',  'RAZAS'
        $r = $r -creplace '(?<!\.)\bDEmps\b',  'Razas'
        $r = $r -creplace '(?<!\.)\bdemps\b',  'razas'
        $r = $r -creplace '(?<!\.)\bEMPS\b',   'CEMPS'
        $r = $r -creplace '(?<!\.)\bEmps\b',   'Cemps'
        $r = $r -creplace '(?<!\.)\bemps\b',   'cemps'
        return $r
    }

    # Fase 2: corrigir linhas
    $resultado = [System.Collections.ArrayList]::new()
    $inSigCdEmpBusca = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Rastreio de bloco AbrirBusca sobre SigCdEmp
        if ($linha -match '(?i)^\s*PROCEDURE\s+\w+' -or $linha -match '(?i)^\s*ENDPROC\b') {
            $inSigCdEmpBusca = $false
        }
        if ($linha -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
            # Olhar frente por "SigCdEmp" nas proximas 4 linhas
            for ($j = $i; $j -lt [Math]::Min($i + 4, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)"SigCdEmp"') {
                    $inSigCdEmpBusca = $true
                    break
                }
            }
        }
        if ($linha -match '(?i)^\s*loc_oBusca\.Release\s*\(') {
            $inSigCdEmpBusca = $false
        }

        # (a) Linha contem SigCdEmp E algum token quebrado (mesma linha)
        if ($linha -match '(?i)SigCdEmp' -and $linha -match '(?i)\b(emps|nemp|ncomps|NComps|demps|DEmps)\b') {
            $linha = & $substituirTokens $linha
        }

        # (b) Dentro de bloco AbrirBusca* de SigCdEmp: mAddColuna E argumentos do CREATEOBJECT
        if ($inSigCdEmpBusca) {
            # mAddColuna("emps"|...) -> mAddColuna("cemps"|...) preservando case
            if ($linha -match '(?i)mAddColuna\s*\(\s*"(emps|nemp|ncomps|demps|Emps|Nemp|NComps|DEmps|EMPS|NEMP|NCOMPS|DEMPS)"') {
                $linha = & $substituirTokens $linha
            }
            # 3o arg do CREATEOBJECT (filter col) â€” linha com "SigCdEmp"
            if ($linha -match '(?i)"SigCdEmp"\s*,\s*"[^"]+"\s*,\s*"(emps|nemp|ncomps|demps|Emps|Nemp|NComps|DEmps|EMPS|NEMP|NCOMPS|DEMPS)"') {
                $linha = & $substituirTokens $linha
            }
        }

        # (c) Referencias <cursor>.emps/.nemp/.NComps/.DEmps para cursores identificados
        foreach ($cursor in $cursoresEmp.Keys) {
            # Case-insensitive match do nome do cursor, case-preserving do campo
            $rxCursor = [regex]::Escape($cursor)
            if ($linha -imatch "$rxCursor\.\s*(emps|nemp|ncomps|demps|NComps|DEmps|Emps|Nemp|EMPS|NEMP|NCOMPS|DEMPS)\b") {
                $linha = [regex]::Replace($linha, "(?i)($rxCursor)(\.\s*)(EMPS|Emps|emps|NCOMPS|NComps|ncomps|NEMP|Nemp|nemp|DEMPS|DEmps|demps)\b", {
                    param($m)
                    $prefixo = $m.Groups[1].Value + $m.Groups[2].Value
                    $token   = $m.Groups[3].Value
                    switch -CaseSensitive ($token) {
                        'EMPS'   { return $prefixo + 'CEMPS' }
                        'Emps'   { return $prefixo + 'Cemps' }
                        'emps'   { return $prefixo + 'cemps' }
                        'NCOMPS' { return $prefixo + 'RAZAS' }
                        'NComps' { return $prefixo + 'Razas' }
                        'ncomps' { return $prefixo + 'razas' }
                        'NEMP'   { return $prefixo + 'RAZAS' }
                        'Nemp'   { return $prefixo + 'Razas' }
                        'nemp'   { return $prefixo + 'razas' }
                        'DEMPS'  { return $prefixo + 'RAZAS' }
                        'DEmps'  { return $prefixo + 'Razas' }
                        'demps'  { return $prefixo + 'razas' }
                        default  { return $m.Value }
                    }
                })
            }
        }

        if ($linha -ne $original) {
            Add-Correcao -Tipo "SIGCDEMP-COLUNAS-CANONICAS" -Linha ($i + 1) `
                -Original $original.Trim() `
                -Corrigido $linha.Trim() `
                -Descricao "Pattern #125: SigCdEmp tem colunas 'Cemps' (char(3), PK) e 'Razas' (char(40), razao social), NAO 'Emps'/'NComps'/'emps'/'nemp'. Runtime tipico: SQL Server 'Nome de coluna Emps invalido' ao digitar codigo empresa. Cuidado: SigCdBal.emps e SigIvTrh.emps EXISTEM - regra so aplica quando FROM/lookup eh SigCdEmp. Origem Erro44 (2026-07-16, FormSigReAiv + FormSIGREHCP)."
        }
        [void]$resultado.Add($linha)
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #126: Corrigir-SigCdEmpTextBoxMaxLength
# Bug: TextBox de codigo empresa (txt_4c_Empresa/CEmps/Emps) mapeia para
# SigCdEmp.Cemps (char(3)), mas o gerador omite MaxLength (default VFP9=0
# unlimited) ou estima por Width=33px (~2 chars) gerando MaxLength=2.
# User digita menos que 3 chars, SQL Server pad-completa e ValidarEmpresa
# retorna descricao â€” mas relatorio filtra SigCdBal.emps que nao acha
# registros (nomes de empresa geralmente sao 3 chars).
# Screenshot Erro45: "Empresa: [00] MARCELLA BAHIA" â€” user digitou "00".
#
# Deteccao: bloco WITH ... .txt_4c_(Empresa|C?Emps|CEmp) ate ENDWITH.
# Acao:
#   (a) .MaxLength = N com N != 3 -> altera para 3
#   (b) .MaxLength ausente -> injeta .MaxLength = 3 antes do ENDWITH
# Idempotente. Escopo estrito ao WITH do TextBox alvo.
#
# Origem: Erro45 (2026-07-16, FormSigReAiv screenshot + sweep 15 forms).
# Complementa Pattern #125 (mesma tabela SigCdEmp, dominio UI).
#==============================================================================
function Corrigir-SigCdEmpTextBoxMaxLength {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $resultado = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    $i = 0
    while ($i -lt $resultado.Count) {
        $linha = $resultado[$i]
        # Detecta abertura de bloco WITH ...txt_4c_(Empresa|C?Emps|CEmp)
        if ($linha -match '(?i)^\s*WITH\s+.+\.txt_4c_(Empresa|C?Emps|CEmp)\s*$') {
            # Coletar bloco ate ENDWITH
            $idxMaxLen = -1
            $curVal = $null
            $idxEndWith = -1
            $indentInterno = ''
            $end = [Math]::Min($i + 60, $resultado.Count - 1)
            for ($j = $i + 1; $j -le $end; $j++) {
                $lj = $resultado[$j]
                if ($lj -match '(?i)^\s*ENDWITH\s*$') { $idxEndWith = $j; break }
                if ($lj -match '(?i)^(\s*)\.MaxLength\s*=\s*(\d+)') {
                    $idxMaxLen = $j
                    $curVal = [int]$Matches[2]
                }
                # Detecta indent do primeiro .Xxx=
                if ($indentInterno -eq '' -and $lj -match '^(\s*)\.\w+\s*=') {
                    $indentInterno = $Matches[1]
                }
            }

            if ($idxEndWith -lt 0) { $i++; continue }

            if ($idxMaxLen -ge 0) {
                # Caso (a): .MaxLength presente
                if ($curVal -ne 3) {
                    $original = $resultado[$idxMaxLen]
                    # Preserva indentacao + alinhamento original, so troca o valor
                    $novaLinha = $original -replace '(?i)(\.MaxLength\s*=\s*)\d+', ('${1}' + '3')
                    $resultado[$idxMaxLen] = $novaLinha
                    Add-Correcao -Tipo "SIGCDEMP-TEXTBOX-MAXLENGTH" -Linha ($idxMaxLen + 1) `
                        -Original $original.Trim() `
                        -Corrigido $novaLinha.Trim() `
                        -Descricao "Pattern #126: TextBox de codigo empresa (mapeia para SigCdEmp.Cemps char(3)) DEVE ter .MaxLength = 3. Valor $curVal estava permitindo entrada incorreta (2 chars aceita quando codigo real tem 3). Origem Erro45 (2026-07-16, FormSigReAiv)."
                }
            } else {
                # Caso (b): .MaxLength ausente - injetar
                if ($indentInterno -eq '') { $indentInterno = '            ' }
                $novaLinha = "$indentInterno.MaxLength   = 3"
                $resultado.Insert($idxEndWith, $novaLinha)
                Add-Correcao -Tipo "SIGCDEMP-TEXTBOX-MAXLENGTH" -Linha ($idxEndWith + 1) `
                    -Original "(.MaxLength ausente no WITH txt_4c_$($Matches[1]))" `
                    -Corrigido ".MaxLength = 3 injetado antes de ENDWITH" `
                    -Descricao "Pattern #126: TextBox de codigo empresa (mapeia para SigCdEmp.Cemps char(3)) sem .MaxLength - default VFP9 eh 0 (unlimited). Injetado .MaxLength = 3 antes do ENDWITH. Origem Erro45 (2026-07-16, FormSigReAiv)."
                # Reposiciona: pula o bloco (agora tem 1 linha a mais)
                $i = $idxEndWith + 1
                continue
            }
        }
        $i++
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

function Corrigir-ReportBOCursorDadosDeclarada {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Filtro rapido: sem THIS.this_cCursorDados no arquivo, skip
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)THIS\.this_cCursorDados') { return $Linhas }

    # Se ja tem declaracao (linha `this_cCursorDados = ...`), skip - idempotente
    if ($conteudo -match '(?im)^\s*this_cCursorDados\s*=') { return $Linhas }

    # Localiza DEFINE CLASS XxxBO AS RelatorioBase (case-insensitive)
    $idxDefineClass = -1
    $idxEndDefine = -1
    $classBase = ''
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($idxDefineClass -lt 0 -and $Linhas[$i] -match '(?i)^\s*DEFINE\s+CLASS\s+(\w+)\s+AS\s+RelatorioBase\b') {
            $idxDefineClass = $i
            $classBase = $Matches[1]
        }
        elseif ($idxDefineClass -ge 0 -and $Linhas[$i] -match '(?i)^\s*ENDDEFINE\b') {
            $idxEndDefine = $i
            break
        }
    }

    if ($idxDefineClass -lt 0) { return $Linhas }
    if ($idxEndDefine -lt 0) { $idxEndDefine = $Linhas.Count - 1 }

    # Localiza a ultima property `this_XXX =` no bloco (para antes do primeiro PROCEDURE/FUNCTION)
    $idxUltimaProperty = -1
    $indentProperty = ''
    for ($i = $idxDefineClass + 1; $i -le $idxEndDefine; $i++) {
        # Para no primeiro PROCEDURE/FUNCTION (fim do bloco de props)
        if ($Linhas[$i] -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\b') {
            break
        }
        # Match property padrao 'this_<name> = <value>'
        if ($Linhas[$i] -match '^(\s*)this_\w+\s*=') {
            $idxUltimaProperty = $i
            $indentProperty = $Matches[1]
        }
    }

    if ($idxUltimaProperty -lt 0) { return $Linhas }

    # Injetar apos a ultima property
    $resultado = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $Linhas.Count; $i++) { [void]$resultado.Add($Linhas[$i]) }

    $novaLinha1 = ''
    $novaLinha2 = $indentProperty + '*-- Pattern #142: injetado pelo CorretorAutomatico (default vazio) - REVISAR e substituir pelo alias do cursor binding do FRX'
    $novaLinha3 = $indentProperty + 'this_cCursorDados = ""     && FIXME Pattern #142 pos-Erro51'

    $resultado.Insert($idxUltimaProperty + 1, $novaLinha3)
    $resultado.Insert($idxUltimaProperty + 1, $novaLinha2)
    $resultado.Insert($idxUltimaProperty + 1, $novaLinha1)

    Add-Correcao -Tipo "REPORTBO-CURSORDADOS-DECLARADA" -Linha ($idxUltimaProperty + 2) `
        -Original "(this_cCursorDados NAO declarada em DEFINE CLASS $classBase AS RelatorioBase)" `
        -Corrigido "this_cCursorDados = `"`" injetado apos ultima property (linha $($idxUltimaProperty + 1))" `
        -Descricao "Pattern #142: BO REPORT $classBase chama THIS.ExecutarReportForm(base, modo, THIS.this_cCursorDados) mas nao declara a property - runtime crash 'Property THIS_CCURSORDADOS is not found'. Injetado default '' (vazio) para nao crashar (Pattern #117 guard 'VARTYPE==C AND !EMPTY' skip o cursor-vazio). REVISAR e substituir pelo alias do cursor binding do FRX legado (consultar PROCEDURE visualizacao em tasks/task<NNN>/<base>_form_codigo_fonte.txt - buscar cursor do ultimo SELECT/GO TOP antes do REPORT FORM). Origem Erro51 (2026-07-21, FormSIGREAEG)."

    Write-Host "[Pattern #142] $classBase - this_cCursorDados injetado VAZIO - REVISAR e substituir pelo alias do FRX legado" -ForegroundColor Yellow

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #143: Corrigir-IndexOnCollateGeneralWarning
# WARNING-only: sinaliza INDEX ON com chave composta grande em BOs REPORT.
# Sob SET COLLATE TO "GENERAL" (config.prg:182) o limite maximo de chave CDX
# cai de 240 para ~120 bytes. Chaves grandes estouram: "Invalid key length.".
# Correcao manual sugerida: usar ORDER BY no SELECT-SQL (sort in-memory nao
# tem esse limite; ordem de registros eh o que REPORT FORM precisa para
# grupos FRX). Alternativa: SET COLLATE TO "MACHINE" antes do INDEX ON e
# restaurar depois.
# Origem: Erro53 (2026-07-21, FormSIGREAUP, SIGREAUPBO linha 210):
#   INDEX ON Quebra1 + Quebra2 + DTOS(Datas) + STR(Nenvs, 10) TAG Ordem
#   com Quebra1/Quebra2 max=72 chars â†’ total 162 â†’ 324 bytes sob GENERAL.
# NAO auto-refactor porque:
#   (a) INDEX ON usado para SEEK precisa continuar como INDEX (nao vira ORDER BY).
#   (b) Detectar se INDEX eh usado apenas para REPORT FORM eh AST-level.
#   (c) SUBSTR-truncar componentes altera semantica de ordenacao.
# WARNING amarelo permite dev decidir per-case.
#==============================================================================
function Corrigir-IndexOnCollateGeneralWarning {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Filtro: aplica apenas em BOs REPORT (herdam RelatorioBase)
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }

    # INDEX ON <expr>+<expr>+... TAG <tag>
    # Heuristica: 3+ concatenacoes (2+ operadores "+") indicam chave composta grande
    $rx = '^(\s*)INDEX\s+ON\s+(.+?)\s+TAG\s+(\w+)\s*$'

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -notmatch $rx) { continue }

        $expr = $Matches[2]
        $tag  = $Matches[3]

        # Contar operadores "+" (separadores de campos concatenados)
        $plusCount = ([regex]::Matches($expr, '\+')).Count
        if ($plusCount -lt 2) { continue }  # 3+ componentes = risco

        Add-Correcao -Tipo "WARN-INDEX-ON-COLLATE-GENERAL" -Linha ($i + 1) `
            -Original $linha.Trim() `
            -Corrigido "(REVISAR MANUAL) SELECT-SQL com ORDER BY em vez de INDEX ON" `
            -Descricao "Pattern #143 WARNING: INDEX ON com $($plusCount + 1) componentes concatenados (TAG $tag). Sob SET COLLATE TO GENERAL (config.prg) limite CDX cai de 240 para ~120 bytes. Se chave > ~60 chars, runtime crash 'Invalid key length.'. Fix recomendado: substituir por ORDER BY no SELECT-SQL que criou o cursor. Alternativa: SET COLLATE TO MACHINE antes do INDEX e restaurar depois. Origem: Erro53 (2026-07-21, SIGREAUPBO)."

        Write-Host "[Pattern #143] Linha $($i + 1): INDEX ON com $($plusCount + 1) componentes (TAG $tag) - REVISAR (risco Invalid key length sob COLLATE GENERAL)" -ForegroundColor Yellow
    }

    return $Linhas
}

#==============================================================================
# Pattern #144: Corrigir-ReportFormLocVarIIFWarning
# WARNING-only: sinaliza `REPORT FORM (loc_c<Var>) <MODO>` fora do helper
# ExecutarReportForm em BOs REPORT. Cobre o blind spot dos Patterns #117 e
# #123 quando a variavel eh atribuida em multi-linha ou com IIF:
#   loc_cRelatorio = gc_4c_CaminhoReports + ;
#                    IIF(THIS.this_nPercent = 1, "SigReAu2", "SigReAu1")
#   REPORT FORM (loc_cRelatorio) PREVIEW NOCONSOLE
# Pattern #117 exige atribuicao single-line com string literal simples;
# Pattern #123 exige forma inline `REPORT FORM (gc_4c_CaminhoReports + "X")`.
# Nenhum pega o padrao IIF-assigned ou multi-linha.
# Fix manual: refatorar para chamar THIS.ExecutarReportForm(<expr>, "MODO", cursor)
# onde <expr> pode ser a propria IIF, mantendo semantica; injetar helper se
# ausente (template canonico em SIGREAEGBO.prg:1192-1235).
# NAO auto-refactor porque:
#   (a) Decidir cursor correto como 3o param exige leitura de PrepararDados.
#   (b) Multi-linha com `;` requer parser AST, nao regex confiavel.
#   (c) Erro na substituicao quebra REPORT FORM silenciosamente.
# Origem: Erro54 (2026-07-21, FormSIGREAUP/SIGREAUPBO): sem helper, "File
# does not exist" nao indicava qual FRX faltava; sem isolamento de locale,
# FRXs Fortyus renderizavam asteriscos em numericos; sem guard cursor
# vazio, preview em branco.
#==============================================================================
function Corrigir-ReportFormLocVarIIFWarning {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Filtro: aplica apenas em BOs REPORT (herdam RelatorioBase)
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }

    # Localiza range da PROCEDURE ExecutarReportForm (se existir) para excluir
    # chamadas REPORT FORM legitimas dentro do helper canonico.
    $helperStart = -1
    $helperEnd = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($helperStart -lt 0 -and $Linhas[$i] -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?PROCEDURE\s+ExecutarReportForm\b') {
            $helperStart = $i
        }
        elseif ($helperStart -ge 0 -and $Linhas[$i] -match '(?i)^\s*ENDPROC\b') {
            $helperEnd = $i
            break
        }
    }

    # REPORT FORM (<var>) <MODO>  - var comeca com loc_c (variavel local)
    $rx = '^(\s*)REPORT\s+FORM\s+\(\s*(loc_c\w+)\s*\)\s+(PREVIEW|TO\s+PRINTER\s+PROMPT|TO\s+PRINTER)(?:\s+NOCONSOLE)?\s*$'

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        # Skip: dentro do helper canonico
        if ($helperStart -ge 0 -and $i -ge $helperStart -and ($helperEnd -lt 0 -or $i -le $helperEnd)) {
            continue
        }

        $linha = $Linhas[$i]
        if ($linha -notmatch $rx) { continue }

        $varName = $Matches[2]
        $modo    = $Matches[3].Trim()

        Add-Correcao -Tipo "WARN-REPORT-FORM-LOCVAR-IIF" -Linha ($i + 1) `
            -Original $linha.Trim() `
            -Corrigido "(REVISAR MANUAL) THIS.ExecutarReportForm(<expr>, `"$($modo -replace '\s+','_' -replace 'TO_PRINTER_PROMPT','PRINTER_PROMPT' -replace 'TO_PRINTER','PRINTER')`", `"<cursor>`")" `
            -Descricao "Pattern #144 WARNING: REPORT FORM ($varName) fora do helper canonico ExecutarReportForm. Var $varName possivelmente atribuida via IIF ou multi-linha (blind spot dos Patterns #117/#123). Fix manual: refatorar Visualizar/Imprimir/Documento para chamar THIS.ExecutarReportForm(<expr>, `"PREVIEW|PRINTER_PROMPT|PRINTER`", <cursor>); injetar helper se ausente (template SIGREAEGBO.prg:1192-1235). Sem helper: FRX ausente estoura 'File does not exist' generico; FRXs Fortyus renderizam asteriscos em numericos; cursor vazio abre preview em branco. Origem: Erro54 (2026-07-21, SIGREAUPBO)."

        Write-Host "[Pattern #144] Linha $($i + 1): REPORT FORM ($varName) fora do helper canonico - REVISAR e refatorar para THIS.ExecutarReportForm" -ForegroundColor Yellow
    }

    return $Linhas
}

#==============================================================================
# Pattern #145: Corrigir-DestroySemDodefault
# Detecta forms que sobrescrevem PROCEDURE Destroy sem chamar DODEFAULT() no
# final. Isso quebra o FIX menu-shrinks aplicado em FormBase.Destroy (Erro58),
# porque a lÃ³gica de RELEASE POPUP + CriarMenuPrincipal nao roda.
#
# ANTES:
#   PROCEDURE Destroy()
#       IF USED("cursor_X")
#           USE IN cursor_X
#       ENDIF
#   ENDPROC
#
# DEPOIS:
#   PROCEDURE Destroy()
#       IF USED("cursor_X")
#           USE IN cursor_X
#       ENDIF
#       DODEFAULT()   && Injetado - chama FormBase.Destroy (menu-shrinks fix)
#   ENDPROC
#
# Auto-fix seguro: injeta DODEFAULT() como ultima linha antes de ENDPROC.
# So aplica se o form herda de FormBase (checa DEFINE CLASS ... AS FormBase).
# Origem: Erro58 (2026-07-21) â€” 233 forms tinham Destroy override, 1 sem DODEFAULT.
# Sem esse pattern, novos forms migrados podem ficar sem DODEFAULT e perder o
# menu-shrinks fix silenciosamente.
#==============================================================================
function Corrigir-DestroySemDodefault {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Filtro: aplica apenas em forms que herdam de FormBase
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase\b') {
        return $Linhas
    }

    # Localiza bloco PROCEDURE Destroy ... ENDPROC
    $procStart = -1
    $procEnd = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($procStart -lt 0 -and $Linhas[$i] -match '(?i)^\s*PROCEDURE\s+Destroy\s*\(') {
            $procStart = $i
        }
        elseif ($procStart -ge 0 -and $Linhas[$i] -match '(?i)^\s*ENDPROC\b') {
            $procEnd = $i
            break
        }
    }

    if ($procStart -lt 0 -or $procEnd -lt 0) { return $Linhas }

    # Verifica se ja tem DODEFAULT no bloco
    $temDodefault = $false
    for ($i = $procStart; $i -le $procEnd; $i++) {
        if ($Linhas[$i] -match '(?i)DODEFAULT\s*\(\s*\)') {
            $temDodefault = $true
            break
        }
    }

    if ($temDodefault) { return $Linhas }  # Ja OK, skip

    # Injetar DODEFAULT() antes de ENDPROC, respeitando indentacao
    $indent = ""
    # Pega indent da linha anterior a ENDPROC (ou do PROCEDURE + 4 espacos)
    for ($i = $procEnd - 1; $i -gt $procStart; $i--) {
        if ($Linhas[$i] -match '^(\s+)\S') {
            $indent = $Matches[1]
            break
        }
    }
    if ([string]::IsNullOrEmpty($indent)) {
        # Fallback: usar indent do PROCEDURE + 4 espacos
        if ($Linhas[$procStart] -match '^(\s*)PROCEDURE') {
            $indent = $Matches[1] + "    "
        } else {
            $indent = "        "
        }
    }

    $resultado = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($i -eq $procEnd) {
            [void]$resultado.Add($indent + "DODEFAULT()   && FIX menu-shrinks: chama FormBase.Destroy (RELEASE POPUP + CriarMenuPrincipal)")
        }
        [void]$resultado.Add($Linhas[$i])
    }

    Add-Correcao -Tipo "DESTROY-SEM-DODEFAULT" -Linha ($procEnd + 1) `
        -Original "PROCEDURE Destroy sem DODEFAULT" `
        -Corrigido "DODEFAULT injetado antes de ENDPROC" `
        -Descricao "Pattern 145: Form sobrescrevia PROCEDURE Destroy sem chamar DODEFAULT - isso quebrava o fix menu-shrinks em FormBase.Destroy Erro58. Injetado DODEFAULT como ultima linha do bloco para restaurar a cadeia de heranca. Sem esse fix, popups do MSYSMENU Cadastros Movimentos Relatorios renderizam truncados apos este form fechar cache visual stale do VFP9. Origem Erro58 2026-07-21."

    Write-Host "[Pattern #145] PROCEDURE Destroy sem DODEFAULT() - INJETADO" -ForegroundColor Yellow

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #146: Corrigir-GridCheckboxPropsExplicitas
# Detecta AddObject Check1 CheckBox em WITH Column1 e injeta propriedades
# explicitas ReadOnly, Visible, Alignment, Top, Left, Height, Width se ausentes.
#
# ANTES:
#   WITH loc_oGrd.Column1
#       .Width = 15
#       .Sparse = .F.
#       .AddObject Check1 CheckBox
#       .Check1.Caption = ""
#       .CurrentControl = Check1
#       .ControlSource = cursor.SelImp
#   ENDWITH
#
# DEPOIS: Injeta apos .Check1.Caption:
#       .Check1.Alignment = 0
#       .Check1.ReadOnly = .F.
#       .Check1.Visible = .T.
#       .Check1.Top = 9
#       .Check1.Left = 2
#       .Check1.Height = 17
#       .Check1.Width = 22
#
# Motivo: Sem essas props explicitas, CheckBox em Grid Column pode renderizar
# como retangulo pequeno ou nao responder a cliques (VFP9 assume defaults que
# nao funcionam bem em contexto Grid). Origem: Erro59 (2026-07-21, Formsigreato)
# â€” cliques em checkbox nao mudavam estado. Legacy sempre define essas props.
# Complementa Pattern #121 Sparse=.F.
# Idempotente: se qualquer prop ja existe no bloco, skip da mesma prop.
#==============================================================================
function Corrigir-GridCheckboxPropsExplicitas {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)\.AddObject\s*\(\s*"Check1"\s*,\s*"CheckBox"') {
        return $Linhas
    }

    $resultado = [System.Collections.ArrayList]::new()
    $i = 0
    $totalInjecoes = 0

    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]
        [void]$resultado.Add($linha)

        # Detectar linha com .Check1.Caption dentro de WITH Column1 (padrao canonico)
        if ($linha -match '(?i)^(\s*)\.Check1\.Caption\s*=\s*""') {
            $indent = $Matches[1]

            # Verificar se as props ja estao presentes nas proximas ~15 linhas ate ENDWITH
            $j = $i + 1
            $temAlignment = $false; $temReadOnly = $false; $temVisible = $false
            $temTop = $false; $temLeft = $false; $temHeight = $false; $temWidth = $false
            $endWithIdx = -1
            while ($j -lt $Linhas.Count -and ($j - $i) -lt 20) {
                if ($Linhas[$j] -match '(?i)^\s*ENDWITH\s*$') { $endWithIdx = $j; break }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.Alignment\s*=') { $temAlignment = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.ReadOnly\s*=')  { $temReadOnly = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.Visible\s*=')   { $temVisible = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.Top\s*=')       { $temTop = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.Left\s*=')      { $temLeft = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.Height\s*=')    { $temHeight = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Check1\.Width\s*=')     { $temWidth = $true }
                $j++
            }

            # Injetar as ausentes apos .Check1.Caption
            $injetou = $false
            if (-not $temAlignment) { [void]$resultado.Add($indent + '.Check1.Alignment = 0'); $injetou = $true }
            if (-not $temReadOnly)  { [void]$resultado.Add($indent + '.Check1.ReadOnly  = .F.'); $injetou = $true }
            if (-not $temVisible)   { [void]$resultado.Add($indent + '.Check1.Visible   = .T.'); $injetou = $true }
            if (-not $temTop)       { [void]$resultado.Add($indent + '.Check1.Top       = 9'); $injetou = $true }
            if (-not $temLeft)      { [void]$resultado.Add($indent + '.Check1.Left      = 2'); $injetou = $true }
            if (-not $temHeight)    { [void]$resultado.Add($indent + '.Check1.Height    = 17'); $injetou = $true }
            if (-not $temWidth)     { [void]$resultado.Add($indent + '.Check1.Width     = 22'); $injetou = $true }

            if ($injetou) {
                $totalInjecoes++
                Add-Correcao -Tipo "GRID-CHECKBOX-PROPS-EXPLICITAS" -Linha ($i + 2) `
                    -Original ".Check1 sem props explicitas ReadOnly/Visible/Alignment/Top/Left/Height/Width" `
                    -Corrigido "Injetadas props explicitas apos .Check1.Caption" `
                    -Descricao "Pattern 146: CheckBox em Grid Column sem props explicitas nao responde a cliques em runtime. Sem ReadOnly=.F. o VFP9 pode assumir readonly em contexto Grid; sem Top/Left/Height/Width a area clicavel eh menor que o retangulo visual. Injetadas as 7 props canonicas do legado. Origem Erro59 2026-07-21 Formsigreato."
            }
        }

        $i++
    }

    if ($totalInjecoes -gt 0) {
        Write-Host "[Pattern #146] $totalInjecoes bloco(s) Check1 com props explicitas injetadas" -ForegroundColor Yellow
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #147: Corrigir-ReportFormBareSemPath
# Detecta chamadas bare `REPORT FORM <BaseName> PREVIEW|TO PRINTER [PROMPT] NOCONSOLE`
# (sem path, sem parenteses, sem macro `&var.`, sem extensao `.frx`) e substitui
# pelo helper canonico THIS.ExecutarReportForm.
#
# ANTES:
#   REPORT FORM SigReAp4 PREVIEW NOCONSOLE
#   REPORT FORM SigReAp1 TO PRINTER PROMPT NOCONSOLE
#   REPORT FORM SigReGlL TO PRINTER NOCONSOLE
#
# DEPOIS:
#   THIS.ExecutarReportForm("SigReAp4", "PREVIEW")
#   THIS.ExecutarReportForm("SigReAp1", "PRINTER_PROMPT")
#   THIS.ExecutarReportForm("SigReGlL", "PRINTER")
#
# Skip cases (deixados para revisao manual):
#   - Linha termina em `;` (continuacao / expressao macro embutida)
#   - Linha contem `&<var>.` (macro dinamica dentro da clausula) - ex:
#     REPORT FORM SigReIiv TO PRINTER &loc_lcPmt. NOCONSOLE
#   - Linha dentro do helper (contem loc_cFRX) - skip via check especifico
#
# Se helper ExecutarReportForm nao existe no arquivo, injeta antes da primeira
# procedure que emite REPORT FORM (mesma logica do Pattern #117).
#
# Origem: Bug Erro62 (2026-07-24) - sigreappBO.prg linha 905 procedure Visualizar
#         estourou "File does not exist" ao clicar Visualizar em Relatorio de
#         Analise a Pagar/Receber (FRX SigReAp4 nao esta no CWD; VFP9 nao busca
#         em gc_4c_CaminhoReports sem path explicito). Blind spot do Pattern
#         #117 que exigia `&var.` ou `(var)`. Sweep 2026-07-24 identificou 8 BOs
#         restantes com o mesmo anti-padrao (200+ ocorrencias).
#==============================================================================
function Corrigir-ReportFormBareSemPath {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex bare: REPORT FORM <base> <MODE> [NOCONSOLE]
    # <base> = identificador simples (sem `.`, sem `(`, sem `&`, sem `+`)
    # Skip se: linha termina em `;`, contem `&<var>.`, contem `loc_cFRX`,
    # ou <base> parece ser variavel local (dificil detectar - so heuristica).
    $bareRegex = '^(\s*)REPORT\s+FORM\s+([A-Za-z_][A-Za-z0-9_]*)\s+(PREVIEW|TO\s+PRINTER\s+PROMPT|TO\s+PRINTER)(\s+NOCONSOLE)?\s*$'

    $substituicoes = @{}

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Skip linhas do proprio helper (Pattern #117/#123/#147 canonico)
        if ($linha -match 'loc_cFRX') { continue }

        # Skip continuacao ou macro embutida
        if ($linha -match ';\s*$') { continue }
        if ($linha -match '&\w+\.?') { continue }

        if ($linha -notmatch $bareRegex) { continue }

        $indent  = $Matches[1]
        $baseNome = $Matches[2]
        $sufixo  = $Matches[3].Trim().ToUpper() -replace '\s+', ' '

        # Filtro heuristico: skip nomes puramente lowercase muito curtos que
        # podem ser variaveis locais nao rastreadas (raro em bases de FRX, mas
        # seguro). FRX bases legadas geram `SigReXxx`/`sigreapp`/etc. (>=6 chars).
        if ($baseNome.Length -lt 4) { continue }

        $modo = $null
        if     ($sufixo -eq 'PREVIEW')            { $modo = 'PREVIEW' }
        elseif ($sufixo -eq 'TO PRINTER PROMPT')  { $modo = 'PRINTER_PROMPT' }
        elseif ($sufixo -eq 'TO PRINTER')         { $modo = 'PRINTER' }
        if ($null -eq $modo) { continue }

        $substituicoes[$i] = [PSCustomObject]@{
            Indent    = $indent
            Base      = $baseNome
            Modo      = $modo
            LinhaOrig = $linha
        }
    }

    if ($substituicoes.Count -eq 0) { return $Linhas }

    # Helper ja existe?
    $helperExiste = $false
    foreach ($ln in $Linhas) {
        if ($ln -match '(?i)^\s*(PROTECTED\s+)?PROCEDURE\s+ExecutarReportForm\b') {
            $helperExiste = $true
            break
        }
    }

    $helperInsertIdx = -1
    if (-not $helperExiste) {
        $primeiroReportIdx = ($substituicoes.Keys | Sort-Object)[0]
        for ($k = $primeiroReportIdx; $k -ge 0; $k--) {
            if ($Linhas[$k] -match '(?i)^\s*PROCEDURE\s+\w+') {
                $helperInsertIdx = $k
                break
            }
        }
        if ($helperInsertIdx -lt 0) { return $Linhas }
    }

    # Bloco helper canonico (identico ao Pattern #117)
    $helperBloco = @(
        '    *-- ============================================================',
        '    *-- PROCEDURE ExecutarReportForm (Pattern #117 / #147)',
        '    *-- Executa REPORT FORM apenas se o FRX existir; caso contrario,',
        '    *-- exibe MostrarErro descritivo com o path faltante.',
        '    *-- Isola SET POINT/SEPARATOR/REPORTBEHAVIOR durante o REPORT FORM',
        '    *-- porque FRXs legados Fortyus (VFP6/7/8) foram desenhados com',
        '    *-- POINT="." + REPORTBEHAVIOR 80. Sem isolamento o modo 90 remede',
        '    *-- fontes em runtime e mostra asteriscos em campos numericos.',
        '    *-- par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"',
        '    *-- par_cCursorDados: opcional. Se informado e cursor estiver vazio,',
        '    *--   mostra MsgAviso e retorna .F. sem abrir preview vazio.',
        '    *-- ============================================================',
        '    PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)',
        '        LOCAL loc_cFRX',
        '        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")',
        '',
        '        IF NOT FILE(loc_cFRX)',
        '            MostrarErro("Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + "o encontrado:" + CHR(13) + ;',
        '                loc_cFRX + CHR(13) + CHR(13) + ;',
        '                "O FRX legado ainda n" + CHR(227) + "o foi portado para o novo sistema.", "Erro")',
        '            RETURN .F.',
        '        ENDIF',
        '',
        '        IF VARTYPE(par_cCursorDados) == "C" AND !EMPTY(par_cCursorDados)',
        '            IF !USED(par_cCursorDados) OR RECCOUNT(par_cCursorDados) = 0',
        '                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;',
        '                    "Aten" + CHR(231) + CHR(227) + "o")',
        '                RETURN .F.',
        '            ENDIF',
        '        ENDIF',
        '',
        '        LOCAL loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig',
        '        loc_cPointOrig    = SET("POINT")',
        '        loc_cSepOrig      = SET("SEPARATOR")',
        '        loc_nBehaviorOrig = SET("REPORTBEHAVIOR")',
        '        SET POINT TO "."',
        '        SET SEPARATOR TO ","',
        '        SET REPORTBEHAVIOR 80',
        '',
        '        DO CASE',
        '            CASE par_cModo == "PREVIEW"',
        '                REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE',
        '            CASE par_cModo == "PRINTER_PROMPT"',
        '                REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE',
        '            CASE par_cModo == "PRINTER"',
        '                REPORT FORM (loc_cFRX) TO PRINTER NOCONSOLE',
        '        ENDCASE',
        '',
        '        SET POINT TO (loc_cPointOrig)',
        '        SET SEPARATOR TO (loc_cSepOrig)',
        '        SET REPORTBEHAVIOR (loc_nBehaviorOrig)',
        '',
        '        *-- Restaurar menu (Erro63): REPORT FORM PREVIEW abre toolbar propria',
        '        *-- que corrompe cache visual do _MSYSMENU. Sem RELEASE + Criar aqui,',
        '        *-- popups renderizam encolhidos apos preview fechar. Mesmo fix do',
        '        *-- FormBase.Destroy (Erro58) precisa rodar no path REPORT PREVIEW.',
        '        TRY',
        '            SET SYSMENU TO DEFAULT',
        '            RELEASE POPUP popArquivo, popCadastros, popMovimentos, popRelatorios, popFerramentas, popAjuda',
        '            CriarMenuPrincipal()',
        '        CATCH',
        '            *-- CriarMenuPrincipal fora do escopo (teste automatizado) - silencioso',
        '        ENDTRY',
        '',
        '        RETURN .T.',
        '    ENDPROC',
        ''
    )

    $substituicoesPorIdx = @{}
    foreach ($idx in $substituicoes.Keys) {
        $info = $substituicoes[$idx]
        $substituicoesPorIdx[[int]$idx] = "$($info.Indent)THIS.ExecutarReportForm(""$($info.Base)"", ""$($info.Modo)"")"
    }

    $resultado = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if (-not $helperExiste -and $i -eq $helperInsertIdx) {
            foreach ($hl in $helperBloco) { [void]$resultado.Add($hl) }
        }
        if ($substituicoesPorIdx.ContainsKey($i)) {
            [void]$resultado.Add($substituicoesPorIdx[$i])
            continue
        }
        [void]$resultado.Add($Linhas[$i])
    }

    foreach ($idx in $substituicoes.Keys) {
        $info = $substituicoes[$idx]
        $sufixoLegivel = switch ($info.Modo) {
            'PREVIEW'        { 'PREVIEW' }
            'PRINTER_PROMPT' { 'TO PRINTER PROMPT' }
            'PRINTER'        { 'TO PRINTER' }
        }
        Add-Correcao -Tipo "REPORT-FORM-BARE" -Linha ($idx + 1) `
            -Original "REPORT FORM $($info.Base) $sufixoLegivel NOCONSOLE" `
            -Corrigido "THIS.ExecutarReportForm(""$($info.Base)"", ""$($info.Modo)"")" `
            -Descricao "Pattern #147: REPORT FORM bare (sem path/parenteses/macro) substituido por helper canonico. VFP9 busca FRX no CWD ao inves de gc_4c_CaminhoReports; falha silenciosa 'File does not exist' sem indicar path. Blind spot do Pattern #117. Origem Erro62 (2026-07-24, sigreappBO Visualizar)."
    }
    if (-not $helperExiste) {
        Add-Correcao -Tipo "REPORT-FORM-HELPER-INJETADO" -Linha ($helperInsertIdx + 1) `
            -Original "(helper ExecutarReportForm ausente)" `
            -Corrigido "PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)" `
            -Descricao "Pattern #147: helper ExecutarReportForm injetado antes da primeira procedure que emite REPORT FORM bare."
    }

    $saida = New-Object string[] $resultado.Count
    for ($k = 0; $k -lt $resultado.Count; $k++) { $saida[$k] = [string]$resultado[$k] }
    return $saida
}

#==============================================================================
# Pattern #149: Corrigir-ReportBOCabecalhoAusente (WARNING-only)
# Detecta BO REPORT (AS RelatorioBase) que chama REPORT FORM sobre um FRX cujo
# FRT legado contem `crCabecalho` no Dataenvironment, mas o BO NAO cria/popula
# o cursor `crCabecalho`. Sem esse cursor, VFP9 dispara "Alias 'CRCABECALHO'
# is not found." ao clicar Visualizar/Imprimir.
#
# NAO MUTA: implementacao correta requer conhecer os filtros do form (variam
# por relatorio) e nao pode ser gerada automaticamente por regex. Emite WARNING
# amarelo listando os FRXs que exigem crCabecalho, apontando para o template
# canonico em sigreatoBO.prg (pos-Erro64).
#
# Origem: Erro64 (2026-07-28, sigreatoBO Visualizar — "Alias 'CRCABECALHO' is
# not found.").
#==============================================================================
function Corrigir-ReportBOCabecalhoAusente {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: apenas BOs REPORT
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }

    # Guard 2: skip se BO ja tem qualquer referencia a crCabecalho
    if ($conteudo -match '(?i)crCabecalho|this_cCursorCabecalho') {
        return $Linhas
    }

    # Extrair FRX bases usadas pelo BO (3 formas)
    $frxBases = New-Object System.Collections.Generic.HashSet[string]

    # Forma 1: THIS.ExecutarReportForm("Base", ...)
    $rxHelper = [regex]'(?i)ExecutarReportForm\s*\(\s*"([A-Za-z][A-Za-z0-9_]{3,})"'
    foreach ($m in $rxHelper.Matches($conteudo)) {
        [void]$frxBases.Add($m.Groups[1].Value)
    }

    # Forma 2: REPORT FORM <Base> (bare)
    $rxBare = [regex]'(?im)^\s*REPORT\s+FORM\s+([A-Za-z][A-Za-z0-9_]{3,})\s+(PREVIEW|TO\s+PRINTER)'
    foreach ($m in $rxBare.Matches($conteudo)) {
        [void]$frxBases.Add($m.Groups[1].Value)
    }

    # Forma 3: this_cFRXPath = gc_4c_CaminhoReports + "Base.frx"
    $rxProp = [regex]'(?i)gc_4c_CaminhoReports\s*\+\s*"([A-Za-z][A-Za-z0-9_]{3,})\.frx"'
    foreach ($m in $rxProp.Matches($conteudo)) {
        [void]$frxBases.Add($m.Groups[1].Value)
    }

    if ($frxBases.Count -eq 0) { return $Linhas }

    # Diretorio de reports (relativo a este script, em <repo>\automation\)
    $reportsDir = Join-Path $PSScriptRoot "..\projeto\app\reports"
    if (-not (Test-Path $reportsDir)) { return $Linhas }

    # Para cada FRX base, verificar se o FRT contem "crCabecalho"
    $frxComCabecalho = @()
    foreach ($base in $frxBases) {
        # busca case-insensitive por arquivo <Base>.frt
        $frt = Get-ChildItem -Path $reportsDir -Filter "$base.frt" -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($null -eq $frt) { continue }

        try {
            $bytes = [System.IO.File]::ReadAllBytes($frt.FullName)
            $texto = [System.Text.Encoding]::ASCII.GetString($bytes)
            if ($texto -match '(?i)crCabecalho') {
                $frxComCabecalho += $frt.Name
            }
        } catch {
            continue
        }
    }

    if ($frxComCabecalho.Count -eq 0) { return $Linhas }

    # Emite WARNING
    $lista = ($frxComCabecalho -join ", ")
    Add-Correcao -Tipo "WARN-REPORT-CRCABECALHO-AUSENTE" -Linha 1 `
        -Original "(BO REPORT sem cursor crCabecalho)" `
        -Corrigido "(REVISAR MANUAL) Adicionar PROTECTED PROCEDURE CriarCabecalho() + THIS.CriarCabecalho() em PrepararDados" `
        -Descricao "Pattern #149 WARNING: FRX(s) [$lista] contem 'crCabecalho' no Dataenvironment mas BO nao cria/popula esse cursor. Runtime crash 'Alias CRCABECALHO is not found.' ao clicar Visualizar/Imprimir. Fix: implementar PROTECTED PROCEDURE CriarCabecalho() com CREATE CURSOR crCabecalho (Titulo c(200), SubTit c(200), Empresa c(80), MoeCusFs m, CustoFs m, CustoPends m) + INSERT populando Titulo/SubTit/Empresa a partir dos filtros do form; chamar THIS.CriarCabecalho() como PRIMEIRA linha do TRY em PrepararDados; adicionar 'crCabecalho' ao array de cleanup em Destroy. Template canonico: sigreatoBO.prg:CriarCabecalho (pos-Erro64). Variantes de estrutura: SIGREEVVBO.prg:127-130 (menor, sem memo), sigreimpBO.prg:347-361 (via property this_cCursorCabecalho). Origem: Erro64 (2026-07-28, sigreatoBO Visualizar)."

    Write-Host "[Pattern #149] BO REPORT sem crCabecalho - FRX(s) [$lista] exigem esse cursor. REVISAR e implementar CriarCabecalho() (template sigreatoBO.prg pos-Erro64)." -ForegroundColor Yellow

    return $Linhas
}

# =============================================================================
# Pattern #150: fCarregarCambio nao portada -> THIS.CarregarCambio()
# Origem: Erro65 (2026-07-28, SigReAtmBO Visualizar)
# Automavel: substituicao das chamadas E'  segura. Metodo local exige contexto
#            (nome do cursor varia) - emite WARNING para adicionar manualmente.
# =============================================================================
function Corrigir-fCarregarCambioNaoPortada {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: apenas BOs (arquivos *BO.prg)
    # Nao aplicavel a forms/outras classes
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+BO\s+AS\b') {
        return $Linhas
    }

    # Guard 2: se nao ha chamada de fCarregarCambio, nada a fazer
    if ($conteudo -notmatch '(?i)\bfCarregarCambio\s*\(') {
        return $Linhas
    }

    # Detecta variantes de metodo local existente
    $temCarregarCambio = $conteudo -match '(?i)PROCEDURE\s+CarregarCambio\s*\(|FUNCTION\s+CarregarCambio\s*\('
    $temObterCotacao   = $conteudo -match '(?i)PROCEDURE\s+ObterCotacao\s*\(|FUNCTION\s+ObterCotacao\s*\('

    # Escolhe o metodo alvo: prefere ObterCotacao se existir (padrao sigprilaBO),
    # senao usa CarregarCambio (padrao SigReAtmBO/sigrebalBO/etc)
    if ($temObterCotacao) {
        $metodoAlvo = 'THIS.ObterCotacao'
    } else {
        $metodoAlvo = 'THIS.CarregarCambio'
    }

    # Substitui todas as chamadas fCarregarCambio( -> <metodoAlvo>(
    # Preserva o restante da linha (argumentos, etc)
    $countSubst = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linhaOriginal = $Linhas[$i]
        # Skip comentarios inteiros
        if ($linhaOriginal -match '^\s*\*') { continue }

        $novaLinha = [regex]::Replace($linhaOriginal, '(?i)\bfCarregarCambio\s*\(', "$metodoAlvo(")
        if ($novaLinha -ne $linhaOriginal) {
            $Linhas[$i] = $novaLinha
            $countSubst++
            Add-Correcao -Tipo "PATTERN-150-FCARREGARCAMBIO" -Linha ($i + 1) `
                -Original $linhaOriginal.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #150: fCarregarCambio() nao foi portada do framework Fortyus. Substituido por $metodoAlvo() (metodo local). Origem: Erro65 (2026-07-28)."
        }
    }

    # Se substituiu chamadas mas o BO NAO tem metodo local, emite WARNING
    if ($countSubst -gt 0 -and -not $temCarregarCambio -and -not $temObterCotacao) {
        Add-Correcao -Tipo "WARN-150-CARREGARCAMBIO-METODO-AUSENTE" -Linha 1 `
            -Original "(BO chama fCarregarCambio mas nao tem CarregarCambio local)" `
            -Corrigido "(REVISAR MANUAL) Adicionar PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_xData) local usando crSigCdCot + crSigCdMoe" `
            -Descricao "Pattern #150 WARNING: chamadas fCarregarCambio() substituidas por THIS.CarregarCambio() mas o BO NAO tem o metodo local implementado. Runtime crash 'File CARREGARCAMBIO.prg does not exist' ao chegar na linha. Fix: implementar PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_xData) local, usando os cursores de cotacao ja carregados em InicializarDados/InicializarCursores (nome varia: crSigCdCot/crSigCdMoe em SigReAtmBO padrao; cursor_4c_SigCdCot/cursor_4c_SigCdMoe em sigreeqeBO). Template canonico: SigReAtmBO.prg:857 ou SigReInvBO.prg:205. Origem: Erro65 (2026-07-28, FormSigReAtm Visualizar)."
        Write-Host "[Pattern #150] $countSubst chamadas fCarregarCambio -> THIS.CarregarCambio substituidas, mas metodo LOCAL AUSENTE. Adicionar manualmente (ver template SigReAtmBO.prg:857)." -ForegroundColor Yellow
    } elseif ($countSubst -gt 0) {
        Write-Host "[Pattern #150] $countSubst chamadas fCarregarCambio -> $metodoAlvo substituidas (metodo local ja existe)." -ForegroundColor Green
    }

    return $Linhas
}

# =============================================================================
# Pattern #151: CheckBox.Value (numerico) atribuido DIRETO a prop LOGICAL
# Origem: Erro65 (2026-07-28, FormSigReAtm/FormBlq/Formsigregli/FormSIGRECTL)
# Automavel: SIM - regex + wrap. Aplica-se apenas em forms (nao em BOs).
# =============================================================================
function Corrigir-CheckBoxValueDiretoLogicalProp {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: apenas Forms (nao BOs, nao FormBase/BusinessBase)
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+Form\w+\s+AS\s+FormBase') {
        return $Linhas
    }

    # Regex: linhas do tipo `.this_l<NOME> = <ALGO>.chk_4c_<NOME>.Value`
    # (opcionalmente com espacos e sem sufixo)
    # Captura:
    #   $1 = indentacao + `.this_l...`
    #   $2 = espaco + `=`
    #   $3 = expressao a envolver (ex: `loc_oCnt.chk_4c_Destino.Value` ou `THIS.cnt_X.chk_4c_Y.Value`)
    $rx = [regex]'(?im)^(\s+\.this_l\w+)\s*(=)\s*(\S+?\.chk_\w+\.Value)\s*$'

    $countSubst = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linhaOriginal = $Linhas[$i]
        # Skip comentarios
        if ($linhaOriginal -match '^\s*\*') { continue }

        $m = $rx.Match($linhaOriginal)
        if ($m.Success) {
            $prop  = $m.Groups[1].Value
            $expr  = $m.Groups[3].Value
            $novaLinha = "$prop = ($expr = 1)"
            $Linhas[$i] = $novaLinha
            $countSubst++
            Add-Correcao -Tipo "PATTERN-151-CHECKBOX-VALUE-LOGICAL" -Linha ($i + 1) `
                -Original $linhaOriginal.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #151: CheckBox.Value eh numerico (0/1); atribuicao direta a prop this_l* (logical) fazia a prop virar numerica, disparando 'Data type mismatch' quando o BO usava em <logical> AND <prop>. Corrigido para envolver com (... = 1). Origem: Erro65 (2026-07-28, FormSigReAtm PrepararDados)."
        }
    }

    if ($countSubst -gt 0) {
        Write-Host "[Pattern #151] $countSubst atribuicoes chk.Value -> prop logical envolvidas com (= 1)." -ForegroundColor Green
    }

    return $Linhas
}

# =============================================================================
# Pattern #152: VAL(SET("Decimals")) dispara erro 11 - SET("Decimals") retorna NUMERIC
# Origem: Erro66 (2026-07-28, sigrebalBO PrepararDados)
# Automavel: SIM - regex simples e sem falso positivo. VAL wrapping do resultado
#            de SET("Decimals") ou SET("REPORTBEHAVIOR") sempre eh bug.
# =============================================================================
function Corrigir-ValSetDecimalsWrap {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex: VAL(  SET(  "DECIMALS"  )  ) - case-insensitive, aspas simples ou duplas
    # Group 1 (whole VAL wrap) substituido por SET("Decimals") capitalizado canonicamente
    $rxDec = [regex]'(?i)VAL\s*\(\s*SET\s*\(\s*(["''])DECIMALS\1\s*\)\s*\)'
    $rxBhv = [regex]'(?i)VAL\s*\(\s*SET\s*\(\s*(["''])REPORTBEHAVIOR\1\s*\)\s*\)'

    $countSubst = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linhaOriginal = $Linhas[$i]
        # Skip comentarios inteiros
        if ($linhaOriginal -match '^\s*\*') { continue }

        $novaLinha = $linhaOriginal
        $novaLinha = $rxDec.Replace($novaLinha, 'SET("Decimals")')
        $novaLinha = $rxBhv.Replace($novaLinha, 'SET("REPORTBEHAVIOR")')

        if ($novaLinha -ne $linhaOriginal) {
            $Linhas[$i] = $novaLinha
            $countSubst++
            Add-Correcao -Tipo "PATTERN-152-VAL-SET-NUMERIC" -Linha ($i + 1) `
                -Original $linhaOriginal.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #152: SET('Decimals') e SET('REPORTBEHAVIOR') ja retornam NUMERIC em VFP9; envolver com VAL() dispara erro 11 'Function argument value, type, or count is invalid.' imediatamente. Fix: remover o wrap VAL(). Origem: Erro66 (2026-07-28, sigrebalBO PrepararDados)."
        }
    }

    if ($countSubst -gt 0) {
        Write-Host "[Pattern #152] $countSubst chamadas VAL(SET(<numeric>)) desembrulhadas (retornam NUMERIC direto em VFP9)." -ForegroundColor Green
    }

    return $Linhas
}

# =============================================================================
# Pattern #153: REPORT Visualizar/Imprimir fall-through — IF !PrepararDados()
#              sem RETURN cai em REPORT FORM com cursor vazio
# Origem: Erro68 (2026-07-28, SigReCgcBO.Visualizar sem MsgAviso "nenhum registro")
# Automavel: injecao de RETURN <flag> antes do ENDIF (fix minimo seguro).
#            Refactor para helper eh WARNING (exige contexto humano).
# =============================================================================
function Corrigir-ReportVisualizarFallthroughPrepara {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard: apenas BOs REPORT
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }

    # Detecta o anti-pattern multi-linha:
    #   IF !THIS.PrepararDados()
    #       loc_lXxx = .F.
    #   ENDIF                       <- injetar RETURN loc_lXxx antes daqui
    #   [maybe uma linha]
    #   REPORT FORM ...
    #
    # Usamos scan linha-a-linha para preservar indentacao original e permitir
    # janela flexivel entre ENDIF e REPORT FORM (ate 3 linhas — cobre variantes
    # com sub-IF de tipo relatorio, e.g. SigReFtpBO).
    $countSubst = 0
    $countWarnRefactor = 0
    $metodosParaRefactor = @()

    # Coleta metodos de contexto (para o WARNING de refactor)
    $currentProc = ""
    $rxProc = [regex]'(?i)^\s*(?:PROTECTED\s+)?(?:PROCEDURE|FUNCTION)\s+(\w+)\s*\('
    $rxEndProc = [regex]'(?i)^\s*ENDPROC\s*$|^\s*ENDFUNC\s*$'

    $i = 0
    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]

        # Track de contexto de PROCEDURE/FUNCTION
        $mProc = $rxProc.Match($linha)
        if ($mProc.Success) {
            $currentProc = $mProc.Groups[1].Value
        } elseif ($rxEndProc.IsMatch($linha)) {
            $currentProc = ""
        }

        # Detecta linha 1: IF !THIS.<Metodo>()
        # Generalizado (Erro110 double-IF): antes so pegava PrepararDados; agora
        # cobre variante DOUBLE-IF onde ha IF !PrepararDados() + IF !MontarCabecalho()
        # (ou similares) consecutivos, ambos fall-through antes de REPORT FORM.
        # Cada IF eh detectado em passe proprio ao avancar o cursor +4.
        if ($linha -match '(?i)^(\s*)IF\s+!\s*THIS\.\w+\s*\(\s*\)\s*$') {
            $indent = $Matches[1]

            # Espera linha 2: <indent+4> loc_l<Name> = .F.
            if (($i + 2) -lt $Linhas.Count) {
                $linha2 = $Linhas[$i + 1]
                $linha3 = $Linhas[$i + 2]

                # BUG FIX (pos-verify Erro68 sweep): capturar $flagVar IMEDIATAMENTE
                # apos o -match da linha2, ANTES do -match da linha3 clobbar $Matches.
                # Antes: `IF (linha2 -match ... AND linha3 -match ENDIF) { flagVar = $Matches[1] }`
                # — o AND com linha3 sobrescreve $Matches, e como o regex ENDIF nao tem
                # capture group, $Matches[1] fica vazio, resultando em `RETURN ` (sem flag).
                $flagVar = ""
                if ($linha2 -match '(?i)^\s+(loc_l\w+)\s*=\s*\.F\.\s*$') {
                    $flagVar = $Matches[1]
                }
                if ($flagVar -ne "" -and $linha3 -match '(?i)^\s*ENDIF\s*$') {

                    # Verifica se ha REPORT FORM em ate 3 linhas apos o ENDIF
                    $hasReportForm = $false
                    for ($j = $i + 3; $j -le [Math]::Min($i + 6, $Linhas.Count - 1); $j++) {
                        if ($Linhas[$j] -match '(?i)REPORT\s+FORM\b') {
                            $hasReportForm = $true
                            break
                        }
                    }

                    if ($hasReportForm) {
                        # Idempotencia: skip se a linha 2 ja tem RETURN adjacente ou se ha
                        # RETURN entre o `= .F.` e o ENDIF (dupla checagem sem contar false-positives)
                        # (a estrutura exata de 3 linhas garante ausencia de RETURN inline)

                        # Extrai a indentacao da linha 2 (loc_lXxx = .F.) para preservar
                        $indentLoc = ""
                        if ($linha2 -match '^(\s+)') { $indentLoc = $Matches[1] }

                        $novaLinhaReturn = "$indentLoc" + "RETURN $flagVar"

                        # Insere a nova linha entre linha2 e linha3 (ENDIF)
                        # PowerShell: array insertion via slicing
                        $Linhas = $Linhas[0..($i + 1)] + @($novaLinhaReturn) + $Linhas[($i + 2)..($Linhas.Count - 1)]

                        $countSubst++

                        Add-Correcao -Tipo "PATTERN-153-VISUALIZAR-FALLTHROUGH" -Linha ($i + 3) `
                            -Original "IF !THIS.PrepararDados() / $flagVar = .F. / ENDIF / [...] / REPORT FORM (fall-through)" `
                            -Corrigido "+ RETURN $flagVar injetado antes do ENDIF (early exit)" `
                            -Descricao "Pattern #153: metodo $currentProc do BO REPORT tinha fall-through do IF !PrepararDados() para REPORT FORM. Injetado RETURN $flagVar como early exit — REPORT FORM nao roda mais com cursor vazio/erro. Fix MINIMO seguro. Para o fix IDEAL (refatorar para THIS.ExecutarReportForm com cursor-empty guard e MsgAviso automatico), ver WARN-153-REFACTOR-HELPER emitido a seguir. Origem: Erro68 (2026-07-28, SigReCgcBO)."

                        # Marca este metodo para WARNING de refactor
                        if ($currentProc -ne "" -and $metodosParaRefactor -notcontains $currentProc) {
                            $metodosParaRefactor += $currentProc
                            $countWarnRefactor++
                        }

                        # Avanca o cursor: pulou +1 linha inserida
                        $i += 4
                        continue
                    }
                }
            }
        }

        $i++
    }

    if ($countSubst -gt 0) {
        Write-Host "[Pattern #153] $countSubst fall-throughs corrigidos com RETURN <flag> injetado (early exit)." -ForegroundColor Green
    }

    if ($countWarnRefactor -gt 0) {
        $lista = ($metodosParaRefactor -join ", ")
        Add-Correcao -Tipo "WARN-153-REFACTOR-HELPER" -Linha 1 `
            -Original "(fall-through corrigido no minimo; refactor completo pendente)" `
            -Corrigido "(REVISAR MANUAL) Refatorar para THIS.ExecutarReportForm(base, modo, cursor)" `
            -Descricao "Pattern #153 WARNING: os metodos [$lista] receberam RETURN injetado como fix minimo, mas ainda usam REPORT FORM raw (sem cursor-empty guard, sem FRX check, sem locale isolation, sem menu restore). Refatorar para fluxo positivo com helper canonico: IF THIS.PrepararDados() / loc_lSucesso = THIS.ExecutarReportForm('<Base>', 'PREVIEW'|'PRINTER_PROMPT'|'PRINTER', THIS.this_cCursorDados) / ENDIF. Se BO nao tem PROTECTED PROCEDURE ExecutarReportForm, injetar do template canonico em SigReAtmBO.prg:857 ou SigReCgcBO.prg (pos-Erro68). Nao automavel porque requer extrair nome-base do FRX (varia por BO: literal, property, ObterNomeFRX() dinamico, IF condicional multi-FRX)."
        Write-Host "[Pattern #153] WARNING: metodos [$lista] ainda usam REPORT FORM raw - refatorar para THIS.ExecutarReportForm (ver WARN-153-REFACTOR-HELPER)." -ForegroundColor Yellow
    }

    return $Linhas
}

# =============================================================================
# Pattern #154: FormBuscaAuxiliar par_cTabela concatenando " WHERE ..."
# Detecta CREATEOBJECT("FormBuscaAuxiliar", ..., "Tabela" + <var>, ...) onde
# a variavel foi definida com prefixo " WHERE ..." — gera SQL com WHERE duplicado
# em runtime (SQL Server: "Sintaxe incorreta proxima a palavra-chave 'WHERE'").
# WARNING-only: nao muta porque o fix requer refactor manual (extrair a condicao
# sem WHERE + adicionar 3 params extras para chegar ao 9o par_cFiltro).
# Bug em Formsigrechp AbrirLookupDesConta+AbrirLookupEmiConta (2026-08-04, Erro87).
# =============================================================================
function Corrigir-FormBuscaAuxiliarWhereConcat {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $countWarn = 0
    $sitesEncontrados = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Detecta o 2o param no formato: "Xxx" + loc_c<var>
        # Pode estar na mesma linha do CREATEOBJECT ou em linha de continuacao (`;`)
        if ($linha -match '"[A-Za-z][A-Za-z0-9_]*"\s*\+\s*(loc_c\w+)\s*,\s*;?\s*$') {
            $varName = $Matches[1]

            # Confirma que estamos num bloco CREATEOBJECT("FormBuscaAuxiliar")
            # Olhar ate 5 linhas para tras
            $ehFormBusca = $false
            for ($j = [Math]::Max(0, $i - 5); $j -le $i; $j++) {
                if ($Linhas[$j] -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') {
                    $ehFormBusca = $true
                    break
                }
            }

            if (-not $ehFormBusca) { continue }

            # Olhar ate 20 linhas para tras a atribuicao dessa variavel
            # e verificar se ela contem " WHERE"
            $temWhere = $false
            for ($j = [Math]::Max(0, $i - 20); $j -lt $i; $j++) {
                # captura padrao: loc_cVar = " WHERE ..."
                if ($Linhas[$j] -match "(?i)^\s*$varName\s*=\s*""\s*WHERE\b") {
                    $temWhere = $true
                    break
                }
                # captura padrao: loc_cVar = loc_cVar + " WHERE ..."
                if ($Linhas[$j] -match "(?i)$varName\s*=\s*$varName\s*\+\s*""\s*(AND\s+)?WHERE\b") {
                    $temWhere = $true
                    break
                }
            }

            if ($temWhere) {
                $sitesEncontrados += "linha $($i + 1)"
                $countWarn++
            }
        }
    }

    if ($countWarn -gt 0) {
        $lista = ($sitesEncontrados -join ", ")
        Add-Correcao -Tipo "WARN-154-FORMBUSCA-WHERE-CONCAT" -Linha 1 `
            -Original "CREATEOBJECT('FormBuscaAuxiliar', ..., 'Tabela' + <var-com-WHERE>, ...) em $lista" `
            -Corrigido "(REVISAR MANUAL) Passar tabela pura + condicao SEM WHERE no 9o param par_cFiltro" `
            -Descricao "Pattern #154 WARNING: encontradas $countWarn ocorrencias de CREATEOBJECT FormBuscaAuxiliar com WHERE concatenado no 2o param (par_cTabela). Isso gera SQL final com DUPLO WHERE = SQL Server 'Sintaxe incorreta proxima a palavra-chave WHERE'. FIX MANUAL: (1) Trocar 2o param para nome puro da tabela (ex: 'SigCdCli'); (2) Extrair a condicao sem prefixo WHERE (ex: loc_cFiltro = 'grupos = ' + EscaparSQL(loc_cGrupo)); (3) Adicionar 3 novos params positionais: `, .F., .T., loc_cFiltro`. FormBuscaAuxiliar concatena internamente ' AND (par_cFiltro)'. Padrao canonico: Formsigrechp.prg:2049-2068 pos-Erro87. Sites: $lista"
        Write-Host "[Pattern #154] WARNING: $countWarn ocorrencias FormBuscaAuxiliar com WHERE em par_cTabela ($lista) - refactor manual necessario." -ForegroundColor Yellow
    }

    return $Linhas
}

# =============================================================================
# Pattern #155: SigCdCli.grclis (coluna inexistente — usar SigCdCli.grupos)
# Detecta SELECT/WHERE em SigCdCli filtrando por grclis — coluna nao existe em
# SigCdCli (pertence a SigChe/SigCqChm). Gera runtime "Invalid column name 'grclis'"
# mascarado em CATCH silencioso de Validar*/AbrirLookup*.
# WARNING-only: nao muta porque a semantica pode variar (grupos pode ser grupocobs,
# grupovens, etc. dependendo do contexto de negocio — precisa validacao humana).
# Bug em Formsigrechp (2026-08-04, Erro87, 6 sites).
# =============================================================================
function Corrigir-SigCdCliGrclisInvalida {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard: file precisa mencionar SigCdCli E grclis
    if ($conteudo -notmatch '(?i)\bSigCdCli\b' -or $conteudo -notmatch '(?i)\bgrclis\b') {
        return $Linhas
    }

    $countWarn = 0
    $sitesEncontrados = @()

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Caso 1: linha contem "AND grclis =" ou "AND grclis=" ou "WHERE grclis"
        # e alguma linha ate 10 acima menciona "FROM SigCdCli" na mesma query concat
        if ($linha -match '(?i)\b(AND|WHERE)\s+grclis\s*=') {
            # Backtrack: procura FROM SigCdCli na mesma sequencia de concat SQL (linhas com `+ ;`)
            $ehSigCdCli = $false
            for ($j = [Math]::Max(0, $i - 15); $j -lt $i; $j++) {
                if ($Linhas[$j] -match '(?i)\bFROM\s+SigCdCli\b') {
                    $ehSigCdCli = $true
                    break
                }
            }
            # Tambem detecta a mesma linha (SQL single-line)
            if ($linha -match '(?i)\bFROM\s+SigCdCli\b.*\bgrclis\s*=') {
                $ehSigCdCli = $true
            }

            if ($ehSigCdCli) {
                $sitesEncontrados += "linha $($i + 1)"
                $countWarn++
            }
        }

        # Caso 2: par_cFiltro literal "grclis = ..." apos CREATEOBJECT FormBuscaAuxiliar "SigCdCli"
        if ($linha -match '(?i)"grclis\s*=') {
            $ehSigCdCliLookup = $false
            for ($j = [Math]::Max(0, $i - 10); $j -le [Math]::Min($i + 10, $Linhas.Count - 1); $j++) {
                if ($Linhas[$j] -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"' -and
                    ($Linhas[$j..([Math]::Min($j + 15, $Linhas.Count - 1))] -join "`n") -match '(?i)"SigCdCli"') {
                    $ehSigCdCliLookup = $true
                    break
                }
            }
            if ($ehSigCdCliLookup) {
                $sitesEncontrados += "linha $($i + 1)"
                $countWarn++
            }
        }
    }

    if ($countWarn -gt 0) {
        $lista = ($sitesEncontrados | Select-Object -Unique) -join ", "
        Add-Correcao -Tipo "WARN-155-SIGCDCLI-GRCLIS" -Linha 1 `
            -Original "SELECT/WHERE em SigCdCli filtrando por 'grclis' em $lista" `
            -Corrigido "(REVISAR MANUAL) Trocar 'grclis' por 'grupos' (ou coluna semantica correta: grupocobs/grupovens/etc)" `
            -Descricao "Pattern #155 WARNING: $countWarn ocorrencias filtrando SigCdCli.grclis — coluna NAO EXISTE em SigCdCli. Colunas de grupo disponiveis: grupos, grupocobs, grupomats, grupovens, grupocents, gruprods, grufals. Coluna canonica default: 'grupos' (char 10). grclis pertence a SigChe/SigCqChm (grupo do emitente do cheque). FIX MANUAL: consultar docs/schema.sql (UTF-16 — usar Get-Content -Encoding Unicode) para escolher a coluna semantica correta e substituir 'grclis' por 'grupos' (99% dos casos). Reciproca: em SigChe/SigCqChm com alias, grclis (grupo emissor) e grupos (grupo destino) COEXISTEM e tem semanticas opostas — nao trocar. Padrao canonico: Formsigrechp.prg pos-Erro87. Sites: $lista"
        Write-Host "[Pattern #155] WARNING: $countWarn ocorrencias SigCdCli.grclis ($lista) - substituir por 'grupos' (ou coluna semantica correta) manualmente." -ForegroundColor Yellow
    }

    return $Linhas
}

# =============================================================================
# Pattern #156: gc_4c_CaminhoBase + "reports\..." — path corrompido (falta separador
# + falta navegacao ..\). Substitui pelo canonico gc_4c_CaminhoReports (config.prg
# ja resolve ADDBS + ..\reports\ corretamente).
#
# Variantes cobertas (regex-based):
#   (a) `gc_4c_CaminhoBase + "reports\..."`         → gera "startreports\..." (sem sep)
#   (b) `ADDBS(gc_4c_CaminhoBase) + "reports\..."`  → gera "start\reports\..." (falta ..\)
# Ambas viram: `gc_4c_CaminhoReports + "..."`
#
# Zero falso positivo: `gc_4c_CaminhoBase + "reports\` NUNCA eh valido.
# Idempotente. Auto-mutating (safe).
# Bug em sigrecmmBO/sigrehtcBO/SIGREFXVBO/FormSIGREFXV (2026-08-04, Erro88).
# =============================================================================
function Corrigir-GcCaminhoBasePlusReports {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $countFix = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Skip linhas de comentario (nao mutar em docs/comments)
        if ($linha -match '^\s*\*') { continue }

        # Variante (a): gc_4c_CaminhoBase + "reports\..."
        if ($linha -match 'gc_4c_CaminhoBase\s*\+\s*"reports\\') {
            $linha = $linha -replace 'gc_4c_CaminhoBase\s*\+\s*"reports\\', 'gc_4c_CaminhoReports + "'
        }
        # Variante (b): ADDBS(gc_4c_CaminhoBase) + "reports\..."
        if ($linha -match 'ADDBS\s*\(\s*gc_4c_CaminhoBase\s*\)\s*\+\s*"reports\\') {
            $linha = $linha -replace 'ADDBS\s*\(\s*gc_4c_CaminhoBase\s*\)\s*\+\s*"reports\\', 'gc_4c_CaminhoReports + "'
        }

        if ($linha -ne $original) {
            $Linhas[$i] = $linha
            $countFix++
            Add-Correcao -Tipo "PATH-FRX-CAMINHOREPORTS" -Linha ($i + 1) `
                -Original $original.Trim() `
                -Corrigido $linha.Trim() `
                -Descricao "Pattern #156: 'gc_4c_CaminhoBase + \`"reports\\...\`"' gera path corrompido (falta separador ou navegacao ..\\). Substituido por 'gc_4c_CaminhoReports + \`"...\`"' (config.prg ja resolve corretamente). Origem: Erro88 (2026-08-04, FormSigReCmm)."
        }
    }

    if ($countFix -gt 0) {
        Write-Host "[Pattern #156] $countFix path(s) FRX/reports corrigido(s) para gc_4c_CaminhoReports." -ForegroundColor Green
    }

    return $Linhas
}

# =============================================================================
# Pattern #157: Dead code `IF !FILE(loc_cFrx)` com LOCAL nao atribuida
# Sintoma: dialog "Function argument value, type, or count is invalid." (erro 11)
#         ao clicar Visualizar/Imprimir em BO REPORT.
# Causa raiz: template deixou bloco `IF !FILE(loc_cFrx) / MsgErro/MsgAviso / ENDIF`
#         em Visualizar/Imprimir, mas `loc_cFrx` foi declarado LOCAL e nunca
#         atribuido. LOCAL default = .F. → FILE(.F.) dispara erro 11 → CATCH
#         mostra msg generica "Function argument value...". O bloco eh residuo
#         legado — o helper THIS.ExecutarReportForm ja valida FRX com MostrarErro
#         descritivo (Pattern #117).
# Fix seguro (Shape A): remove o bloco `IF !FILE(loc_cFrx) ... ENDIF` inteiro se:
#   1. BO herda de RelatorioBase
#   2. `loc_cFrx` nunca eh atribuido no arquivo inteiro (grep `loc_cFrx\s*=`)
#      (excluindo a linha de LOCAL declaration)
#   3. Bloco eh seguido por `THIS.ExecutarReportForm(...)` em ate 5 linhas
# WARNING para Shape B/C (IF-ELSE, loc_cFrx atribuido conditionally): manual.
# Origem: Erro89 (2026-08-05, Formsigrecmm sigrecmmBO.prg).
# =============================================================================
function Corrigir-DeadCodeIfFileLocFrx {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard: apenas BOs REPORT
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }

    # Guard: `loc_cFrx` NUNCA pode ser atribuido no arquivo (indica uso legitimo)
    # Regex captura `loc_cFrx =` (assignment), NAO `loc_cFrx,` ou `loc_cFrx)`
    # em LOCAL declarations. `loc_cFrx3 =` NAO deve casar (word boundary).
    # CASE-SENSITIVE: o dead-code bug usa `loc_cFrx` (r minusculo), enquanto o
    # helper canonico Pattern #117 usa `loc_cFRX` (FRX maiusculo). Sem case-sensitive,
    # o assign do helper (`loc_cFRX = FULLPATH(...)`) gera falso positivo.
    $rxAssign = [regex]'\bloc_cFrx\b\s*='
    if ($rxAssign.IsMatch($conteudo)) {
        # loc_cFrx atribuido em algum lugar — WARNING-only (manual review)
        Add-Correcao -Tipo "WARN-157-LOC_CFRX-ASSIGNED" -Linha 1 `
            -Original "loc_cFrx atribuido em algum ponto do arquivo" `
            -Corrigido "(REVISAR MANUAL) Verificar se IF !FILE(loc_cFrx) usa valor valido ou dead-code" `
            -Descricao "Pattern #157 WARNING: BO REPORT tem atribuicoes a loc_cFrx (nao eh Shape A puro). Verificar cada Visualizar/Imprimir se loc_cFrx eh atribuido ANTES do IF !FILE — se nao for, remover bloco morto manualmente. Se for legitimo (raw REPORT FORM ao inves de helper), refatorar para THIS.ExecutarReportForm. Origem: Erro89 (2026-08-05, Formsigrecmm)."
        return $Linhas
    }

    # Detecta e remove bloco Shape A:
    #   IF !FILE(loc_cFrx)              <- linha i
    #       <1-4 linhas do corpo>       <- linhas i+1 ate ENDIF
    #   ENDIF                            <- linha do ENDIF
    #   [ate 5 linhas neutras]
    #   THIS.ExecutarReportForm(...)    <- required tell
    $countRemocao = 0
    $novaLinhas = @()
    $i = 0

    while ($i -lt $Linhas.Count) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*IF\s*!\s*FILE\s*\(\s*loc_cFrx\s*\)\s*$') {
            # Achou header do bloco. Localiza matching ENDIF (procurar dentro de 8 linhas).
            $enderIdx = -1
            for ($j = $i + 1; $j -le [Math]::Min($i + 8, $Linhas.Count - 1); $j++) {
                if ($Linhas[$j] -match '(?i)^\s*ENDIF\s*$') {
                    $enderIdx = $j
                    break
                }
                # Se aparecer ELSE, aborta (Shape B — nao remover)
                if ($Linhas[$j] -match '(?i)^\s*ELSE\s*$') {
                    $enderIdx = -2
                    break
                }
            }

            if ($enderIdx -gt 0) {
                # Verifica que apos o ENDIF ha THIS.ExecutarReportForm em ate 5 linhas
                $hasHelper = $false
                for ($k = $enderIdx + 1; $k -le [Math]::Min($enderIdx + 5, $Linhas.Count - 1); $k++) {
                    if ($Linhas[$k] -match '(?i)THIS\.ExecutarReportForm\s*\(') {
                        $hasHelper = $true
                        break
                    }
                }

                if ($hasHelper) {
                    # REMOVE o bloco inteiro (linhas i ate enderIdx inclusive)
                    $countRemocao++
                    Add-Correcao -Tipo "PATTERN-157-DEAD-CODE-LOC_CFRX" -Linha ($i + 1) `
                        -Original "IF !FILE(loc_cFrx) / [$(($enderIdx - $i - 1)) linhas do corpo] / ENDIF (bloco morto — loc_cFrx sempre .F.)" `
                        -Corrigido "(bloco removido — helper ExecutarReportForm ja valida FRX)" `
                        -Descricao "Pattern #157: Bloco IF !FILE(loc_cFrx) morto em BO REPORT (loc_cFrx declarado LOCAL, nunca atribuido, default .F. → FILE(.F.) dispara erro 11 `"Function argument value, type, or count is invalid.`" ao clicar Visualizar/Imprimir). Removido — helper Pattern #117 THIS.ExecutarReportForm ja faz FULLPATH+FILE+MostrarErro descritivo. Origem: Erro89 (2026-08-05, Formsigrecmm)."

                    # Skip o bloco
                    $i = $enderIdx + 1
                    continue
                }
            } elseif ($enderIdx -eq -2) {
                # Shape B (IF-ELSE) — WARNING only
                Add-Correcao -Tipo "WARN-157-IF-ELSE-LOC_CFRX" -Linha ($i + 1) `
                    -Original "IF !FILE(loc_cFrx) ... ELSE THIS.ExecutarReportForm(...) ENDIF" `
                    -Corrigido "(REVISAR MANUAL) Unwrap ELSE branch (remove IF/ELSE/ENDIF, keep ExecutarReportForm)" `
                    -Descricao "Pattern #157 WARNING: BO REPORT tem `IF !FILE(loc_cFrx)` seguido de ELSE THIS.ExecutarReportForm. Auto-fix nao aplicavel (Shape B). Remover IF header + THEN body + ELSE + ENDIF, manter apenas o corpo do ELSE. Origem: Erro89 (2026-08-05, sigrehtcBO)."
            }
        }

        $novaLinhas += $linha
        $i++
    }

    # Se removeu blocos, tenta tambem limpar `loc_cFrx` da LOCAL declaration
    # (se ficou orphan). So se ha ZERO referencias a loc_cFrx apos as remocoes.
    if ($countRemocao -gt 0) {
        $conteudoNovo = $novaLinhas -join "`n"
        # CASE-SENSITIVE (mesmo motivo do $rxAssign — nao contar `loc_cFRX` do helper)
        $rxUso = [regex]'\bloc_cFrx\b'
        # Conta usos APENAS fora de LOCAL declarations
        $usosForaLocal = 0
        foreach ($ln in $novaLinhas) {
            if ($ln -match '(?i)^\s*LOCAL\s+') { continue }
            if ($rxUso.IsMatch($ln)) { $usosForaLocal++ }
        }

        if ($usosForaLocal -eq 0) {
            # Limpa loc_cFrx das LOCAL declarations (CASE-SENSITIVE via -cmatch/-creplace
            # — nao remover `LOCAL loc_cFRX` do helper Pattern #117, so o `loc_cFrx` do dead-code)
            for ($k = 0; $k -lt $novaLinhas.Count; $k++) {
                if ($novaLinhas[$k] -cmatch '(?-i)^\s*LOCAL\s+.*\bloc_cFrx\b') {
                    $original = $novaLinhas[$k]
                    # Remove `, loc_cFrx` OU `loc_cFrx, ` OU `loc_cFrx ` (isolado)
                    $novo = $novaLinhas[$k]
                    $novo = $novo -creplace '(?-i)\s*,\s*loc_cFrx\b', ''
                    $novo = $novo -creplace '(?-i)\bloc_cFrx\s*,\s*', ''
                    $novo = $novo -creplace '(?-i)\s*\bloc_cFrx\b\s*$', ''
                    if ($novo -ne $original) {
                        $novaLinhas[$k] = $novo
                        Add-Correcao -Tipo "PATTERN-157-LOCAL-CLEANUP" -Linha ($k + 1) `
                            -Original $original.Trim() `
                            -Corrigido $novo.Trim() `
                            -Descricao "Pattern #157: `loc_cFrx` removido da LOCAL declaration apos remocao do bloco IF !FILE(loc_cFrx) (variavel virou orphan)."
                    }
                }
            }
        }

        Write-Host "[Pattern #157] $countRemocao bloco(s) IF !FILE(loc_cFrx) morto(s) removido(s)." -ForegroundColor Green
    }

    return $novaLinhas
}

# =============================================================================
# Pattern #158: STR(<coluna_char>, N) em textbox de lookup dispara VFP9 erro 11
# Sintoma: dialog "Function argument value, type, or count is invalid." ao
#         digitar/validar codigo em textbox de lookup (ex: Grande Grupo).
# Causa raiz: migrador wrapou `codigos` (char em SigCdGpr) com `STR(codigos, N)`
#         assumindo numerico. STR() em VFP9 EXIGE numeric first arg — passar
#         char dispara erro 11.
# Fix: `ALLTRIM(STR(<cursor>.<char_col>, N))` -> `ALLTRIM(<cursor>.<char_col>)`
# Colunas char CONHECIDAS via schema.sql (whitelist conservador):
#   codigos (SigCdGpr char(3), SigCdGcr char(10), SigCdCta, outros)
#   cgrus (char(3)), cemps (char(3)), iclis (char(10)), cpros (char(14)),
#   cunis (char(3)), dopes (char(2)), grupos (char(10)), classes (char(10))
# Detector case-insensitive na coluna (VFP9 nao diferencia case em colunas
# de cursor). Idempotente. Skip comentarios.
# Origem: Erro90-a (2026-08-05, FormSigReCmp — 6 sites).
#
# ATENCAO CRITICA (Erro93 2026-08-06): `codigos` NAO eh universalmente char.
# SigCdTom.codigos = numeric(2,0). Se o arquivo tem `FROM SigCdTom` ou
# `CREATE CURSOR ... Codigos N(`, remover STR de `Codigos` INTRODUZ erro 11
# em runtime (form nao abre). Pattern agora faz safety-check por-arquivo:
# blacklists 'codigos' quando o arquivo contem SigCdTom ou declara Codigos
# como numeric. NUNCA replicar manualmente esse Pattern sem consultar
# schema.sql — commits "chore mudanca manual pos-sweep" que removem STR
# por analogia sao a fonte #1 de regressao (bug em SigReCmpBO:124).
# =============================================================================
function Corrigir-StrEmColunaCharDoCursor {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Whitelist de colunas CHAR conhecidas (schema.sql). NAO inclui colunas que
    # existem como char em algumas tabelas e numeric em outras — evita falso positivo.
    $colsChar = @(
        'codigos','cgrus','cemps','iclis','cpros','cunis','dopes',
        'grupos','classes','internos','sgrus','mercs','materiais','cbars',
        'trocos','emps','razas','cortes','dgrus','descs','descrs','rclis'
    )

    # SAFETY-CHECK Erro93: se o arquivo contem contexto de tabela com coluna
    # NUMERIC de mesmo nome (SigCdTom.codigos = numeric(2,0)), remover 'codigos'
    # do whitelist. Detector conservador olha marcadores textuais no arquivo:
    #   - "FROM SigCdTom" (SELECT populando cursor de SigCdTom)
    #   - "Codigos N(" ou "codigos N(" (CREATE CURSOR declarando codigos numeric)
    # Isso evita over-fix que quebra formas Init/InicializarDados no runtime.
    $fileText = ($Linhas -join "`n")
    $temSigCdTom = ($fileText -match '(?i)\bFROM\s+SigCdTom\b') `
                -or ($fileText -match '(?i)\bcodigos\s+N\s*\(')
    if ($temSigCdTom) {
        $colsChar = @($colsChar | Where-Object { $_ -ne 'codigos' })
        Write-Host "[Pattern #158] SAFETY: arquivo contem SigCdTom/Codigos N() — 'codigos' removido do whitelist (evita Erro93)." -ForegroundColor Yellow
    }
    $colsPattern = ($colsChar -join '|')

    # Match: STR( <optional cursor.> <col> , N ) — permitir espacos
    #   Grupos capturados:
    #     1 = prefixo antes de STR
    #     2 = coluna qualificada (com ou sem cursor prefix)
    #     3 = restante depois do )
    # Nao usa lookbehind/lookahead complexo — simples greedy replace por linha
    $rx = [regex]"(?i)\bSTR\s*\(\s*((?:[A-Za-z_]\w*\.)?(?:$colsPattern))\s*,\s*\d+\s*\)"

    $countFix = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $original = $linha

        # Skip comentarios e strings SQL (identificaveis por aspas)
        if ($linha -match '^\s*\*') { continue }
        # Se a linha eh string SQL (contem SELECT/WHERE/AND em maiuscula sem STR ao redor
        # como codigo VFP) pular — STR em SQL Server tem semantica diferente
        # Heuristica simples: se ha aspas em torno do STR, provavelmente eh string SQL
        # Solucao: verificar se STR esta dentro de aspas duplas ou colchetes
        # Skip se linha tem `"` OU `[` antes do STR match posicionado
        $matches = $rx.Matches($linha)
        if ($matches.Count -eq 0) { continue }

        # Reconstruir linha aplicando o replace so em posicoes fora de string
        $novaLinha = $linha
        foreach ($m in $matches) {
            $prefix = $novaLinha.Substring(0, $m.Index)
            # Detectar string context: contar aspas duplas e colchetes ate o match
            $quoteCount = ($prefix.ToCharArray() | Where-Object { $_ -eq '"' }).Count
            $bracketOpen = ($prefix.ToCharArray() | Where-Object { $_ -eq '[' }).Count
            $bracketClose = ($prefix.ToCharArray() | Where-Object { $_ -eq ']' }).Count

            $inString = ($quoteCount % 2 -eq 1) -or ($bracketOpen -gt $bracketClose)
            if ($inString) { continue }

            # Substitui STR(col,N) por col — mas so nesta occurrence
            $col = $m.Groups[1].Value
            $novaLinha = $novaLinha.Remove($m.Index, $m.Length).Insert($m.Index, $col)
        }

        if ($novaLinha -ne $original) {
            $Linhas[$i] = $novaLinha
            $countFix++
            Add-Correcao -Tipo "PATTERN-158-STR-COLUNA-CHAR" -Linha ($i + 1) `
                -Original $original.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #158: STR() envolvia coluna CHAR conhecida (schema.sql) — VFP9 STR() exige NUMERIC first arg, dispara erro 11 'Function argument value, type, or count is invalid.' ao runtime. Removido STR() — coluna ja eh string. Origem: Erro90-a (2026-08-05, FormSigReCmp Grande Grupo — 6 sites)."
        }
    }

    if ($countFix -gt 0) {
        Write-Host "[Pattern #158] $countFix STR(char_col, N) removido(s)." -ForegroundColor Green
    }

    return $Linhas
}

# =============================================================================
# Pattern #159: InputMask "#+" em textbox char (.Value = "") bloqueia letras
# Sintoma: usuario nao consegue digitar letras num campo cujo codigo no banco
#         pode ser alfanumerico (ex: SigCdGpr.codigos char(3) suporta "A01").
# Causa raiz: migrador copiou InputMask numerico (`##`, `###`) do legado sem
#         checar tipo da coluna. Em VFP9, `#` no InputMask aceita apenas
#         digitos/espacos/sinais — bloqueia letras. Combinacao invalida:
#         `.InputMask = "##"` + `.Value = ""` (char).
# Fix: substituir `.InputMask = "##..#"` por `.MaxLength = N` quando textbox
#         tem `.Value = ""` na mesma janela WITH (indicativo de char).
# Detector: procurar `.InputMask = "#+"` seguido em ate 5 linhas ANTES ou
#         DEPOIS por `.Value = ""` (string vazia — indica char).
# Se `.Value = 0` (numeric), MANTER InputMask.
# Idempotente. Skip comentarios.
# Origem: Erro90-b (2026-08-05, FormSigReCmp Grande Grupo txt_4c__cd_ggrupo).
# =============================================================================
function Corrigir-InputMaskHashEmTextBoxChar {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $countFix = 0
    $rxInputMask = [regex]'(?i)^(\s*)\.InputMask\s*=\s*"(#+)"'
    $rxValueString = [regex]'(?i)^\s*\.Value\s*=\s*""'
    $rxValueNumeric = [regex]'(?i)^\s*\.Value\s*=\s*[+-]?\d'

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*\*') { continue }

        $m = $rxInputMask.Match($linha)
        if (-not $m.Success) { continue }

        $indent = $m.Groups[1].Value
        $hashes = $m.Groups[2].Value
        $maxLen = $hashes.Length

        # Verificar contexto: procurar .Value = "" ou .Value = 0 nas 6 linhas ANTES/DEPOIS
        $valueString = $false
        $valueNumeric = $false
        $start = [Math]::Max(0, $i - 6)
        $end = [Math]::Min($Linhas.Count - 1, $i + 6)
        for ($j = $start; $j -le $end; $j++) {
            if ($j -eq $i) { continue }
            if ($rxValueString.IsMatch($Linhas[$j])) { $valueString = $true; break }
            if ($rxValueNumeric.IsMatch($Linhas[$j])) { $valueNumeric = $true; break }
        }

        if ($valueNumeric) {
            # OK — mantido, numerico com InputMask numerico
            continue
        }

        if (-not $valueString) {
            # Ambiguo — nao muta, emite WARNING
            Add-Correcao -Tipo "WARN-159-INPUTMASK-AMBIGUO" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido "(REVISAR MANUAL) Verificar se .Value do TextBox eh char (`"`") ou numeric (0)" `
                -Descricao "Pattern #159 WARNING: .InputMask = `"$hashes`" encontrado sem .Value proximo (janela 6 linhas). Se coluna eh char, trocar por .MaxLength = $maxLen. Origem: Erro90-b (2026-08-05, FormSigReCmp)."
            continue
        }

        # Fix: trocar .InputMask = "##" por .MaxLength = N
        $novaLinha = "$indent.MaxLength     = $maxLen"
        $Linhas[$i] = $novaLinha
        $countFix++
        Add-Correcao -Tipo "PATTERN-159-INPUTMASK-CHAR-TO-MAXLENGTH" -Linha ($i + 1) `
            -Original $linha.Trim() `
            -Corrigido $novaLinha.Trim() `
            -Descricao "Pattern #159: .InputMask = `"$hashes`" (bloqueia letras) trocado por .MaxLength = $maxLen porque TextBox tem .Value = `"`" (char). VFP9 `#` no InputMask aceita apenas digitos, mas coluna char pode conter letras (ex: SigCdGpr.codigos char(3) = 'A01'). Origem: Erro90-b (2026-08-05, FormSigReCmp Grande Grupo)."
    }

    if ($countFix -gt 0) {
        Write-Host "[Pattern #159] $countFix InputMask `#` trocado(s) por MaxLength em TextBox char." -ForegroundColor Green
    }

    return $Linhas
}

# =============================================================================
# Pattern #160: Referencia <Cursor>.<Col> onde <Col> nao esta no SELECT do cursor
# WARNING-only — nao muta porque parse de SQL eh fragil.
# Sintoma: dialog "Variable 'XXX' is not found." em runtime.
# Causa raiz: migrador prefixa/renomeia coluna sem checar SELECT list.
#   Ex: SELECT a.Emps FROM SigMvCab a INTO CURSOR CrSigMvCab; depois
#       CrSigMvCab.Cemps (com C invento) → erro.
# Detector: para cada cursor local (SQLEXEC/SELECT INTO CURSOR), extrair
#   SELECT list, comparar com todas as referencias <Cursor>.<Col>.
# Origem: Erro91 (2026-08-05, SigReCmpBO.prg CrSigMvCab.Cemps vs SELECT a.Emps).
# =============================================================================
function Corrigir-CursorColunaInexistente {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Extrair mapping <Cursor> -> [<colunas selecionadas>]
    # Fontes: SQLEXEC(..., loc_cSQL, "<CursorName>") + SELECT INTO CURSOR <CursorName>
    # Simplificacao: capturar apenas cursores locais (nao SigCd*/Tmp* pre-existentes).
    # Regex para SELECT list: pega a lista entre SELECT e FROM na variavel loc_cSQL

    $cursoresColunas = @{}

    # Encontrar SQLEXEC(..., loc_cSQL, "CursorName")
    $rxSqlExec = [regex]'(?im)SQLEXEC\s*\(\s*\w+\s*,\s*(loc_c\w+|"[^"]+")\s*,\s*"([^"]+)"'
    foreach ($m in $rxSqlExec.Matches($conteudo)) {
        $cursorName = $m.Groups[2].Value
        if (-not $cursoresColunas.ContainsKey($cursorName)) {
            $cursoresColunas[$cursorName] = @{}
        }
    }

    # Encontrar SELECT INTO CURSOR <name>
    $rxSelectInto = [regex]'(?im)INTO\s+CURSOR\s+(\w+)'
    foreach ($m in $rxSelectInto.Matches($conteudo)) {
        $cursorName = $m.Groups[1].Value
        if (-not $cursoresColunas.ContainsKey($cursorName)) {
            $cursoresColunas[$cursorName] = @{}
        }
    }

    if ($cursoresColunas.Count -eq 0) { return $Linhas }

    # Para cada cursor, tentar extrair SELECT list olhando 20 linhas antes do SQLEXEC/SELECT INTO
    # Heuristica conservadora: se cursor for Cr<Table>, incluir colunas da tabela do SELECT
    # Nao vamos fazer analise SQL completa aqui — apenas emitir WARNING generico

    # Simplificacao: contar referencias <Cursor>.<Col> e emitir INFO de cursores encontrados
    $countRefs = 0
    foreach ($cursorName in $cursoresColunas.Keys) {
        $rxRef = [regex]"(?i)\b$([regex]::Escape($cursorName))\.(\w+)\b"
        foreach ($m in $rxRef.Matches($conteudo)) {
            $col = $m.Groups[1].Value
            if (-not $cursoresColunas[$cursorName].ContainsKey($col)) {
                $cursoresColunas[$cursorName][$col] = 0
            }
            $cursoresColunas[$cursorName][$col]++
            $countRefs++
        }
    }

    # Emitir INFO consolidado (apenas 1x, nao por linha)
    if ($countRefs -gt 0) {
        # Nao emite WARN salvo se detectar padrao suspeito — mantido como no-op para
        # esta versao. Detector real requer parse SQL. Marcar TODO no futuro.
        # (Placeholder para futuras iteracoes)
    }

    return $Linhas
}

#==============================================================================
# Pattern #163: Corrigir-SigMvCempsJoinInvalido
# WARNING-only: sinaliza JOINs SQL que referenciam <alias>.cemps quando o
# alias binds a tabela Sig*Mv* (movimento) ou SigFiChc.
#
# Coluna de empresa tem naming irregular entre tabelas Sig*:
#   - MOVIMENTO (SigMvCab, SigMvItn, SigMvNfi, SigMvPar, SigMvCcr): "emps" (sem C)
#   - MESTRE   (SigCdEmp): "cemps" (com C)
#   - IRREGULARIDADES: SIGFICHC usa "emps" (apesar de "Fi" de master),
#                      SIGFITEF usa "cemps" (apesar de "Fi" de master).
#
# Migrador tipicamente ESPELHA `e.cemps` do lado master para `a.cemps` do lado
# movimento (JOIN erro-espelho), gerando SQL Server "Nome de coluna 'cemps'
# invalido" ao clicar Visualizar/Imprimir.
#
# NAO auto-refactor porque parse SQL fragil:
#   (a) precisa mapear alias -> tabela em cada JOIN (dificil sem parser SQL);
#   (b) muitos JOINs legitimos usam `a.cemps = b.cemps` onde AMBOS aliases
#       bindam SigCdEmp/SIGFITEF (mestres com cemps) — falso positivo alto;
#   (c) refactor requer verificacao humana contra schema.sql.
#
# Detector: regex `[a-z_]+\.[Cc]emps\s*=\s*[a-z_]+\.[Cc]emps` dentro de strings
# SQL (aspas duplas). Para cada match, tenta descobrir tabela do alias no mesmo
# SQL (FROM <T> <alias> OU JOIN <T> <alias>). Se algum alias binds Sig*Mv* ou
# SIGFICHC, emite WARN-163-SIGMV-CEMPS com aliases + tabelas + linha.
#
# Origem: Erro108 (2026-08-12, FormSigReCog Visualizar — "Nome de coluna
# 'cemps' invalido"). Sweep confirmou 4 BOs afetados (sigrecogBO, sigrecsmBO,
# SIGREDIRBO, CecBO). Complementa Pattern #160 (invented C prefix em cursor.col).
#==============================================================================
# =============================================================================
# Pattern #216 (Erro197, 2026-10-08, FormCEP) - WARNING, nunca muta.
# O migrador DESCARTA `Format` e `InputMask` declarados no SCX. No FormCEP os
# 10 sumiram: o CEP exibia 07083280 sem mascara e os campos aceitavam
# minuscula onde o legado forca MAIUSCULA (`Format = "K!"`).
#
# Compara por CONTAGEM contra o dump do legado, nunca por nome: o PILAR 3 manda
# RENOMEAR os objetos (getTipoNomes -> txt_4c_TipoNomes), entao casar legado x
# migrado pelo nome nunca funciona (regras #30/#39). Gate do DUMP, como
# #202/#203/#204: sem dump, silencio.
#
# Ignora `Format = ""` / `InputMask = ""` - override VAZIO do Form Designer,
# que nao eh formatacao e inflava a medicao em 678 sites.
#
# NAO muta: o valor certo eh por CONTROLE e sai do dump; o mapeamento objeto
# legado -> objeto migrado eh humano. Auditoria em lote:
# automation\VerificarFormatInputMask.ps1. Skill: secao 243.
# =============================================================================
function Corrigir-FormatInputMaskAusente {
    param([string[]]$Linhas, [string]$Arquivo, [string]$TaskDir)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrWhiteSpace($Arquivo)) { return $Linhas }

    if ([string]::IsNullOrEmpty($TaskDir)) { $TaskDir = Get-TaskDirDoForm -Arquivo $Arquivo }
    if (-not $TaskDir -or -not (Test-Path $TaskDir)) { return $Linhas }

    $cod = Get-ChildItem (Join-Path $TaskDir "*_form_codigo_fonte.txt") -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $cod) { return $Linhas }

    $leg = Get-Content $cod.FullName -Raw
    $legMask = @([regex]::Matches($leg, '(?im)^\s*InputMask\s*=\s*"[^"]+"')).Count
    $legFmt  = @([regex]::Matches($leg, '(?im)^\s*Format\s*=\s*"[^"]+"')).Count
    if (($legMask + $legFmt) -eq 0) { return $Linhas }

    $txt = $Linhas -join "`n"
    $migMask = @([regex]::Matches($txt, '(?im)^\s*\.InputMask\s*=')).Count
    $migFmt  = @([regex]::Matches($txt, '(?im)^\s*\.Format\s*=')).Count

    $faltaMask = $legMask - $migMask
    $faltaFmt  = $legFmt  - $migFmt
    if ($faltaMask -le 0 -and $faltaFmt -le 0) { return $Linhas }

    $sev = if ($faltaMask -gt 0) { "ALTA (InputMask muda o que eh digitado/gravado)" }
           elseif ($leg -match '(?im)^\s*Format\s*=\s*"[^"]*!') { "MEDIA (Format com '!' forca MAIUSCULA)" }
           else { "BAIXA (Format sem '!' - so seleciona ao entrar)" }

    Write-Host "[Pattern #216 WARN] dump declara InputMask=$legMask Format=$legFmt; o .prg tem $migMask/$migFmt - severidade $sev" -ForegroundColor Yellow
    Add-Correcao -Tipo "WARN-216-FORMAT-INPUTMASK-AUSENTE" -Linha 0 `
        -Original "(form inteiro)" `
        -Corrigido "(nao mutado - o valor sai do dump, controle a controle)" `
        -Descricao ("Pattern #216 WARNING: o dump do legado declara $legFmt Format e $legMask InputMask nao-vazios, mas este .prg tem $migFmt e $migMask - faltam $faltaFmt Format e $faltaMask InputMask. Severidade $sev. " + "O migrador descarta essas duas propriedades e o defeito so aparece na TELA: no FormCEP o CEP exibia `"07083280`" em vez de `"07083-280`" (InputMask = `"99999-999`") e os campos aceitavam minuscula onde o legado forca MAIUSCULA (Format = `"K!`"). Compila limpo, nenhum outro gate pega. " + "NAO auto-fixado: o valor certo eh por CONTROLE e sai do dump, e o mapeamento objeto legado -> objeto migrado eh HUMANO porque o PILAR 3 manda renomear (getTipoNomes -> txt_4c_TipoNomes) - casar por nome nunca funciona (regras #30/#39). Conferir no dump e transcrever. " + "Cuidado: `"Format = ''`" / `"InputMask = ''`" no dump sao override VAZIO do Form Designer, nao formatacao - ignorar. " + "Auditoria em lote: automation\VerificarFormatInputMask.ps1. Skill: secao 243. Origem: Erro197 (FormCEP).")

    return $Linhas
}

# Cache (por sessao) de quais tabelas tem 'emps' e/ou 'cemps', lido do schema
# canonico. UTF-16: -Raw respeita o BOM (regra #14). Devolve $null quando o
# schema nao esta disponivel ou veio truncado - nesse caso o pattern NAO opina,
# em vez de inventar defeito.
function Get-ColunasEmpresaSchema {
    if ($null -ne $script:MapaColEmpresa) { return $script:MapaColEmpresa }

    $schema = Join-Path (Get-RaizRepo4c) "docs\schema.sql"
    if (-not (Test-Path $schema)) { $script:MapaColEmpresa = @{}; return $script:MapaColEmpresa }

    $txt = Get-Content $schema -Raw
    $mapa = @{}
    foreach ($m in [regex]::Matches($txt, '(?is)CREATE TABLE \[dbo\]\.\[([A-Za-z0-9_]+)\]\((.*?)\r?\n\)')) {
        $corpo = $m.Groups[2].Value
        $mapa[$m.Groups[1].Value.ToLower()] = @{
            emps  = ($corpo -match '(?i)\[emps\]\s+\[')
            cemps = ($corpo -match '(?i)\[cemps\]\s+\[')
        }
    }
    # schema curto demais = encoding errado (regra #14): nao opinar
    if ($mapa.Count -lt 100) { $mapa = @{} }
    $script:MapaColEmpresa = $mapa
    return $script:MapaColEmpresa
}

function Corrigir-SigMvCempsJoinInvalido {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Erro196 (2026-10-08): a lista fixa de "tabelas movimento" era uma
    # HEURISTICA DE PREFIXO e errava nos dois sentidos - SIGCDCEG/SIGCDACE/
    # SIGCDCMI/SIGCMCAB sao mestre e usam 'emps' sem C, e nenhuma delas estava
    # na lista. O sweep do Erro108 chegou a liberar CegBO/COMBO/ICMBO como
    # seguros por esse raciocinio e deixou 8 sites quebrados por ~2 meses.
    # Agora quem decide eh o schema.
    $colsEmpresa = Get-ColunasEmpresaSchema
    if ($colsEmpresa.Count -eq 0) { return $Linhas }

    # Qualquer <alias>.emps / <alias>.cemps - nao so o par espelhado
    $rxJoin = [regex]'(?i)\b([a-z_]\w*)\.(c?emps)\b'

    # O alias tem de ser resolvido DENTRO DO MESMO STATEMENT, nunca por janela
    # de N linhas: no sigtosenBO os dois ramos de um IF reusam o alias 'a' com
    # TABELAS DIFERENTES a 4 linhas de distancia (SigCdEmp no IF, SigCdAcE no
    # ELSE). Com janela de +-15 o pattern resolvia 'a' pelo ramo errado - perdia
    # o defeito real E inventava um falso no codigo ja corrigido. Mesma colisao
    # de alias/variavel das regras #11 e #44.
    $blocos = @()
    $buf = ""; $ini = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '^\s*(\*|&&)') { continue }
        if ($buf -eq "") { $ini = $i }
        $buf += " " + $l
        if ($l -notmatch ';\s*$') { $blocos += ,@($ini, $buf); $buf = "" }
    }
    if ($buf -ne "") { $blocos += ,@($ini, $buf) }

    foreach ($bloco in $blocos) {
        $iBloco  = $bloco[0]
        $sqlTxt  = $bloco[1]

        if ($sqlTxt -notmatch '(?i)"[^"]*\bc?emps\b[^"]*"') { continue }
        if ($sqlTxt -notmatch '(?i)\b(FROM|JOIN)\s+') { continue }

        $matches = $rxJoin.Matches($sqlTxt)
        if ($matches.Count -eq 0) { continue }

        foreach ($m in $matches) {
            $alias = $m.Groups[1].Value
            $col   = $m.Groups[2].Value.ToLower()

            $rxAlias = [regex]"(?i)(?:FROM|JOIN)\s+(\w+)\s+(?:AS\s+)?$([regex]::Escape($alias))\b"
            $mA = $rxAlias.Match($sqlTxt)
            if (-not $mA.Success) { continue }

            $tabela = $mA.Groups[1].Value
            $chave  = $tabela.ToLower()
            if (-not $colsEmpresa.ContainsKey($chave)) { continue }

            # A coluna escrita existe mesmo nessa tabela? Se sim, nada a dizer.
            if ($colsEmpresa[$chave][$col]) { continue }

            $certa = if ($col -eq 'cemps') { 'emps' } else { 'cemps' }
            if (-not $colsEmpresa[$chave][$certa]) { continue }   # nem uma nem outra: outro problema

            $linha = $Linhas[$iBloco]
            Add-Correcao -Tipo "WARN-163-COLUNA-EMPRESA" -Linha ($iBloco + 1) `
                -Original $linha.Trim() `
                -Corrigido "(REVISAR MANUAL) $alias.$col -> $alias.$certa (tabela $tabela tem '$certa')" `
                -Descricao "Pattern #163 WARNING: '$alias.$col' mas o alias '$alias' binds a tabela '$tabela', que no schema canonico tem '$certa' e NAO tem '$col'. O SQL Server rejeita em RUNTIME com `"Nome de coluna '$col' invalido`" - compila limpo, nenhum gate de sintaxe pega. Causa tipica: o migrador ESPELHA o nome do lado mestre no outro lado do JOIN; conferir o SELECT da mesma query, que costuma ja estar certo. NAO deduzir por prefixo: medido no schema, SIGCDCEG/SIGCDACE/SIGCDCMI/SIGCMCAB sao mestre e usam 'emps' sem C, enquanto SigFiTef usa 'cemps' apesar do prefixo Fi - foi essa deducao que fez o sweep do Erro108 liberar CegBO/COMBO/ICMBO como seguros e deixar 8 sites quebrados por ~2 meses. Auditoria em lote: automation\VerificarColunaEmpresaSQL.ps1. Skill: secao 242. Origem: Erro108 (sigrecogBO), revisado no Erro196 (CegBO)."

            Write-Host "[Pattern #163] Linha $($iBloco + 1): $alias.$col mas $tabela tem '$certa' - REVISAR" -ForegroundColor Yellow
        }
    }

    return $Linhas
}

#==============================================================================
# Pattern #164: Corrigir-PrepararDadosUncondSuccessFlag
# WARNING-only: sinaliza PrepararDados de BO REPORT que tem
#   `loc_l<flag> = .T.` INCONDICIONAL apos IF que setou .F. (sem ELSE).
#
# Anti-padrao (sigrecprBO.prg antes do fix Erro110):
#   IF loc_nResult < 0
#       THIS.this_cMensagemErro = "Erro"
#       loc_lSucesso = .F.
#   ENDIF
#   SELECT (cursor)
#   GO TOP
#   loc_lSucesso = .T.        <- SOBRESCREVE flag error!
#
# PrepararDados sempre retorna .T. mesmo com SQL error. Visualizar/Imprimir
# chegam ao REPORT FORM com cursor invalido/vazio.
#
# Fix (manual): envolver success-path em ELSE do IF error:
#   IF loc_nResult < 0
#       loc_lSucesso = .F.
#   ELSE
#       SELECT (cursor)
#       GO TOP
#       loc_lSucesso = .T.
#   ENDIF
#
# WARNING-only: refactor exige contexto — precisa identificar onde termina
# o "success path" e envolver o bloco todo em ELSE (nao trivial via regex
# sem parse AST). Emite WARN-164-PREPDADOS-UNCOND-TRUE.
#
# Origem: Erro110 (2026-08-12, sigrecprBO/sigreifxBO/SigReInfBO/SIGREIPSBO).
# Complementa Pattern #153 (fall-through downstream — em Visualizar/Imprimir).
#==============================================================================
function Corrigir-PrepararDadosUncondSuccessFlag {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard: apenas BOs REPORT
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }

    # Track de contexto de PROCEDURE/FUNCTION
    $currentProc = ""
    $rxProc = [regex]'(?i)^\s*(?:PROTECTED\s+)?(?:PROCEDURE|FUNCTION)\s+(\w+)\b'
    $rxEndProc = [regex]'(?i)^\s*ENDPROC\s*$|^\s*ENDFUNC\s*$'

    # Estado por-metodo: em PrepararDados, viu IF de erro que setou flag=.F. sem ELSE
    $inPrepararDados = $false
    $sawErrorFlagFalseNoElse = $false
    $flagVar = ""
    $lineOfErrorIf = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Track de contexto de PROCEDURE/FUNCTION
        $mProc = $rxProc.Match($linha)
        if ($mProc.Success) {
            $currentProc = $mProc.Groups[1].Value
            $inPrepararDados = ($currentProc -match '(?i)^(PrepararDados|Processar|MontarDados)$')
            $sawErrorFlagFalseNoElse = $false
            $flagVar = ""
            $lineOfErrorIf = 0
            continue
        } elseif ($rxEndProc.IsMatch($linha)) {
            $currentProc = ""
            $inPrepararDados = $false
            $sawErrorFlagFalseNoElse = $false
            continue
        }

        if (-not $inPrepararDados) { continue }

        # Detecta bloco: IF <condicao_erro> / [body] / loc_l<flag> = .F. / ENDIF
        # (sem ELSE entre o = .F. e ENDIF)
        # Heuristica: linha eh `IF loc_nResult < 0` ou `IF !THIS.<metodo>()`
        if ($linha -match '(?i)^\s*IF\s+(!|loc_nResult\s*<\s*0|.+?<\s*0)') {
            # Procurar dentro do IF (ate ENDIF/ELSE) por loc_l<name> = .F.
            $depth = 1
            $foundFlagFalse = ""
            $hasElse = $false
            for ($j = $i + 1; $j -lt $Linhas.Count -and $j -lt ($i + 40); $j++) {
                $linhaJ = $Linhas[$j]
                if ($linhaJ -match '(?i)^\s*IF\b') { $depth++ }
                elseif ($linhaJ -match '(?i)^\s*ENDIF\b') {
                    $depth--
                    if ($depth -eq 0) { break }
                }
                elseif ($linhaJ -match '(?i)^\s*ELSE\s*$' -and $depth -eq 1) {
                    $hasElse = $true
                    break
                }
                elseif ($linhaJ -match '(?i)^\s+(loc_l\w+)\s*=\s*\.F\.\s*$' -and $depth -eq 1) {
                    $foundFlagFalse = $Matches[1]
                }
            }

            if ($foundFlagFalse -ne "" -and -not $hasElse) {
                $sawErrorFlagFalseNoElse = $true
                $flagVar = $foundFlagFalse
                $lineOfErrorIf = $i + 1
            }
        }
        # Detecta linha suspeita: loc_l<flag> = .T. (mesmo flag que foi setado .F. antes)
        elseif ($sawErrorFlagFalseNoElse -and $linha -match "(?i)^\s+$([regex]::Escape($flagVar))\s*=\s*\.T\.\s*$") {
            Add-Correcao -Tipo "WARN-164-PREPDADOS-UNCOND-TRUE" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido "(REVISAR MANUAL) Envolver success-path em ELSE do IF error (linha $lineOfErrorIf)" `
                -Descricao "Pattern #164 WARNING: em $currentProc, `$flagVar = .T.` INCONDICIONAL sobrescreve o `.F.` setado no IF de erro (linha $lineOfErrorIf). PrepararDados sempre retorna .T. mesmo com erro. Fix: envolver o bloco de success-path em ELSE explicito do IF error. Origem: Erro110 (2026-08-12, sigrecprBO)."

            Write-Host "[Pattern #164] Linha $($i + 1): $flagVar = .T. incondicional em $currentProc (IF error na linha $lineOfErrorIf sem ELSE) - REVISAR" -ForegroundColor Yellow

            # Reset para evitar duplicar WARNING
            $sawErrorFlagFalseNoElse = $false
        }
    }

    return $Linhas
}

#==============================================================================
# Pattern #165: Corrigir-ReportPageFrameTopOffsetWarning
# WARNING-only: detecta form REPORT que declarou pgf_4c_Paginas.Top = N (>= 50)
# em ConfigurarPageFrame e cujo ConfigurarPaginaLista adiciona controles a
# `loc_oPag`/`loc_oPagina` (referencia a Page1) com `.Top = X` onde X >= N.
# Isso indica que o gerador esqueceu de subtrair PageFrame.Top dos Tops
# absolutos legado. Como coordenadas dentro de Page1 sao RELATIVAS ao Page,
# usar Top absoluto legado empurra todos os controles N pixels pra baixo,
# desalinhando labels/textboxes e cortando os ultimos controles do form.
#
# NAO auto-fix porque:
#   (a) Precisaria heuristica confiavel para distinguir "layout legado nao
#       subtraido" de "layout intencional > PageFrame.Top" (raro mas possivel).
#   (b) Alguns forms REPORT podem ter cabecalho interno na Page com Top alto
#       legitimo (ex: sub-titulo dentro de Page ocupando 30-40px).
#   (c) Buttons(N) INTERNOS a OptionGroup/CommandGroup usam Top relativo ao
#       grupo, nao devem ser mexidos — parser regex nao distingue nesting sem
#       AST completo.
#
# Fix manual: subtrair PageFrame.Top de cada control.Top em ConfigurarPaginaLista
# (labels, textboxes, o proprio Top do OptionGroup/CommandGroup) exceto Buttons(N)
# dentro de grupos. Referencia canonica: Formsigrecrf.prg (task066) faz correto.
#
# Origem: Erro113 (2026-08-13, Formsigrecnt "Contagem por Localizacao"): 23
# controles em Page1 com Top absoluto legado (Label1.Top=106, ..., OptOrdem.Top=289)
# apesar de PageFrame.Top=85 e comentario `"Posicoes: original top - 85"` no
# proprio codigo. Sintoma: layout inteiro shifted-down; OptionGroups Localizacoes/
# Ordenacao (Y > 350 = form.Height) cortados do form.
#==============================================================================
function Corrigir-ReportPageFrameTopOffsetWarning {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: apenas forms REPORT (herdam FormBase, mas contem
    # 'AS RelatorioBase' no BO OU marcador de fase 3 REPORT)
    # Melhor heuristica: presenca de `ConfigurarPageFrame` E `ConfigurarPaginaLista`
    # ambos protected na mesma classe (padrao pipeline multi-fase REPORT).
    if ($conteudo -notmatch '(?i)PROTECTED\s+PROCEDURE\s+ConfigurarPageFrame\b') { return $Linhas }
    if ($conteudo -notmatch '(?i)PROTECTED\s+PROCEDURE\s+ConfigurarPaginaLista\b') { return $Linhas }

    # Guard 2: extrair PageFrame.Top do bloco ConfigurarPageFrame
    # Padrao: `loc_oPgf.Top    = 85` ou `THIS.pgf_4c_Paginas.Top = 85`
    $pgfTop = 0
    $inCfgPgf = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '(?i)^\s*PROTECTED\s+PROCEDURE\s+ConfigurarPageFrame\b') {
            $inCfgPgf = $true
            continue
        }
        if ($inCfgPgf -and $linha -match '(?i)^\s*ENDPROC\s*$') {
            $inCfgPgf = $false
            continue
        }
        if ($inCfgPgf -and $linha -match '(?i)^\s*(loc_oPgf|THIS\.pgf_4c_Paginas)\.Top\s*=\s*(\d+)\s*$') {
            $pgfTop = [int]$Matches[2]
            break
        }
    }

    if ($pgfTop -lt 50) { return $Linhas }  # PageFrame.Top pequeno = sem offset relevante

    # Guard 3: varrer ConfigurarPaginaLista procurando `.Top = X` (X >= pgfTop)
    # em WITH cujo alvo eh `loc_oPag(ina)?.<controle>` (nao dentro de WITH .Buttons(N))
    $inCfgLista = $false
    $inButtonsWith = $false
    $buttonsWithDepth = 0
    $suspects = @()  # array de @{Line=N; Top=X; Ctrl=nome}
    $lastCtrl = ""

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        if ($linha -match '(?i)^\s*PROTECTED\s+PROCEDURE\s+ConfigurarPaginaLista\b') {
            $inCfgLista = $true
            continue
        }
        if ($inCfgLista -and $linha -match '(?i)^\s*ENDPROC\s*$') {
            $inCfgLista = $false
            continue
        }
        if (-not $inCfgLista) { continue }

        # Track de WITH nested — pular Tops dentro de WITH .Buttons(N)
        if ($linha -match '(?i)^\s*WITH\s+\.Buttons\s*\(') {
            $inButtonsWith = $true
            $buttonsWithDepth++
            continue
        }
        if ($inButtonsWith -and $linha -match '(?i)^\s*ENDWITH\s*$') {
            $buttonsWithDepth--
            if ($buttonsWithDepth -le 0) {
                $inButtonsWith = $false
                $buttonsWithDepth = 0
            }
            continue
        }
        if ($inButtonsWith) { continue }

        # Captura nome do controle a partir do WITH pai (para melhor mensagem)
        if ($linha -match '(?i)^\s*WITH\s+loc_oPag(ina)?\.(\w+)\s*$') {
            $lastCtrl = $Matches[2]
            continue
        }

        # `.Top = X` fora de WITH .Buttons — checa se X >= pgfTop
        if ($linha -match '^\s*\.Top\s*=\s*(\d+)\s*$') {
            $topVal = [int]$Matches[1]
            if ($topVal -ge $pgfTop) {
                $suspects += [PSCustomObject]@{
                    Line = ($i + 1)
                    Top  = $topVal
                    Ctrl = $lastCtrl
                }
            }
        }
    }

    # Emitir WARN se 3+ controles suspeitos (evita falso positivo isolado)
    if ($suspects.Count -ge 3) {
        $suggestedFix = "Subtrair -$pgfTop de cada .Top acima em ConfigurarPaginaLista (exceto Buttons(N) internos a Groups)"
        foreach ($susp in $suspects) {
            Add-Correcao -Tipo "WARN-165-REPORT-PGFTOP-OFFSET" -Linha $susp.Line `
                -Original ".Top = $($susp.Top) (ctrl=$($susp.Ctrl))" `
                -Corrigido ".Top = $($susp.Top - $pgfTop)  && legacy $($susp.Top) - PageFrame.Top($pgfTop)" `
                -Descricao "Pattern #165 WARNING: PageFrame.Top=$pgfTop mas ConfigurarPaginaLista tem $($suspects.Count) controles com .Top>=PageFrame.Top. Isto sugere que os Tops absolutos legado NAO foram subtraidos do offset PageFrame. Coordenadas dentro de Page1 sao RELATIVAS — layout inteiro fica $pgfTop pixels abaixo do esperado (ultimos controles ficam cortados do form). Fix manual: $suggestedFix. Ref canonico: Formsigrecrf.prg (task066). Origem: Erro113 (2026-08-13, Formsigrecnt)."
        }
        Write-Host "[Pattern #165] $($suspects.Count) controles com .Top>=PageFrame.Top($pgfTop) em ConfigurarPaginaLista - REVISAR offset PageFrame" -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-ReportPrepararDadosEmptyCursorGuard {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+\w+\s+AS\s+RelatorioBase\b') { return $Linhas }

    $rxProc     = [regex]'(?i)^\s*(?:PROTECTED\s+)?(?:PROCEDURE|FUNCTION)\s+(\w+)\b'
    $rxEndProc  = [regex]'(?i)^\s*(?:ENDPROC|ENDFUNC)\s*$'
    # So flag de SUCESSO do metodo. Erro263: casar qualquer loc_l<X> envolvia
    # flags de ERRO (loc_lErroNoScan, loc_lAbortou, loc_lFalhou) e de LACO
    # (loc_lbFirst) - invertia a semantica e lia cursor que nem existia.
    $rxFlagTrue = [regex]'^(\s+)(loc_l(?:Sucesso|Resultado|Retorno|Ok))\s*=\s*\.T\.\s*$'
    # Literal SELECT: `SELECT alias_name` (nao `SELECT (var)` nem `SELECT * FROM ...`)
    $rxSelectLit = [regex]'(?i)^\s*SELECT\s+([A-Za-z_][A-Za-z0-9_]*)\s*$'
    # SELECT por expressao: `SELECT (THIS.this_cCursorDados)` - alias nao resolvivel
    $rxSelectExpr = [regex]'(?i)^\s*SELECT\s*\('
    # RECCOUNT check ja existente
    $rxReccount  = [regex]'(?i)\bRECCOUNT\s*\('

    $currentProc = ""
    $inTarget    = $false
    $newLinhas   = @()
    $injectedCount = 0
    # Rastreia posicao (indice em $Linhas) dos flag=.T. ja tratados para evitar loop
    $treatedFlagLines = @{}

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $newLinhas += $linha

        $mProc = $rxProc.Match($linha)
        if ($mProc.Success) {
            $currentProc = $mProc.Groups[1].Value
            $inTarget = ($currentProc -match '(?i)^(PrepararDados|Processar|MontarDados)$')
            continue
        }
        if ($rxEndProc.IsMatch($linha)) {
            $currentProc = ""
            $inTarget = $false
            continue
        }

        if (-not $inTarget) { continue }
        if ($treatedFlagLines.ContainsKey($i)) { continue }

        # Detecta `loc_l<flag> = .T.` (sozinho, sem contexto IF/ELSE ao redor)
        $mFlag = $rxFlagTrue.Match($linha)
        if (-not $mFlag.Success) { continue }

        # Guard 1: proxima linha nao-vazia NAO pode ser ELSE/ENDIF (indicando que
        # ja estamos dentro de bloco condicional que trata sucesso)
        $j = $i + 1
        while ($j -lt $Linhas.Count -and $Linhas[$j].Trim() -eq "") { $j++ }
        if ($j -lt $Linhas.Count) {
            $nextTrim = $Linhas[$j].Trim().ToUpper()
            if ($nextTrim -eq "ELSE" -or $nextTrim -like "ELSEIF*") { continue }
        }

        # Guard 2: linha anterior nao-vazia NAO pode ser ENDIF (ja tratado por IF)
        # nem ELSE (dentro de else de IF que ja checa RECCOUNT)
        $prev = $i - 1
        while ($prev -ge 0 -and $Linhas[$prev].Trim() -eq "") { $prev-- }
        if ($prev -ge 0) {
            $prevTrim = $Linhas[$prev].Trim().ToUpper()
            if ($prevTrim -eq "ELSE") { continue }
        }

        # Guard 3: RECCOUNT check ja existente em ate 15 linhas antes
        $hasReccount = $false
        for ($k = $i - 1; $k -ge [Math]::Max(0, $i - 15); $k--) {
            if ($rxProc.IsMatch($Linhas[$k])) { break }
            if ($rxReccount.IsMatch($Linhas[$k])) { $hasReccount = $true; break }
        }
        if ($hasReccount) { continue }

        # Achar cursor literal em ate 20 linhas antes (SELECT <name>)
        # O SELECT MAIS PROXIMO decide: se for `SELECT (expr)` o alias corrente
        # nao eh resolvivel e NAO se injeta (Erro263: pulava o SELECT (expr) e
        # pegava um cursor auxiliar mais acima, ja fechado com USE IN).
        $cursorName = ""
        $selIdx = -1
        for ($k = $i - 1; $k -ge [Math]::Max(0, $i - 20); $k--) {
            if ($rxProc.IsMatch($Linhas[$k])) { break }
            if ($rxSelectExpr.IsMatch($Linhas[$k])) { break }
            $mSel = $rxSelectLit.Match($Linhas[$k])
            if ($mSel.Success) {
                $cand = $mSel.Groups[1].Value
                if ($cand -match '(?i)^(TOP|DISTINCT|ALL|FROM)$') { continue }
                $cursorName = $cand
                $selIdx = $k
                break
            }
        }

        if ([string]::IsNullOrEmpty($cursorName)) { continue }

        # Cursor fechado entre o SELECT e a flag -> RECCOUNT estouraria "Alias is not found"
        $fechado = $false
        $rxUseIn = [regex]('(?i)^\s*USE\s+IN\s+\(?\s*"?' + [regex]::Escape($cursorName) + '\b')
        for ($k = $selIdx + 1; $k -lt $i; $k++) {
            if ($rxUseIn.IsMatch($Linhas[$k])) { $fechado = $true; break }
        }
        if ($fechado) { continue }

        # SELECT dentro de um ramo que FECHOU antes da flag (Erro267): o cursor
        # so existe naquele ramo. Ex.: `SELECT crProcessar` no OTHERWISE de um
        # DO CASE e a flag depois do ENDCASE - nos outros CASE o alias nao existe.
        # Detecta por indentacao: fim/troca de bloco MAIS EXTERNO que o SELECT.
        $indSel = ($Linhas[$selIdx] -replace '^(\s*).*$', '$1').Replace("`t", "    ").Length
        $rxBloco = [regex]'(?i)^\s*(ENDCASE|ENDIF|ELSE|ELSEIF|CASE\b|OTHERWISE|ENDSCAN|ENDFOR|ENDDO|ENDWITH|ENDTRY|CATCH)\b'
        $saiuDoRamo = $false
        for ($k = $selIdx + 1; $k -lt $i; $k++) {
            if (-not $rxBloco.IsMatch($Linhas[$k])) { continue }
            $indK = ($Linhas[$k] -replace '^(\s*).*$', '$1').Replace("`t", "    ").Length
            if ($indK -lt $indSel) { $saiuDoRamo = $true; break }
        }
        if ($saiuDoRamo) { continue }

        # Envolve `loc_l<flag> = .T.` em IF/ELSE: se RECCOUNT=0, seta mensagem+.F.
        # Funciona tanto dentro de DO WHILE quanto direto no TRY (nao usa EXIT)
        $indent = $mFlag.Groups[1].Value
        $flagName = $mFlag.Groups[2].Value

        # Remove a linha ja adicionada (era `loc_l<flag> = .T.`) e re-injeta em IF/ELSE
        $lastIdx = $newLinhas.Count - 1
        $newLinhas = $newLinhas[0..($lastIdx - 1)]

        $guardLines = @(
            "${indent}*-- Cursor-empty guard (Pattern #167 auto): sem esse guard, ${flagName}=.T."
            "${indent}*   com $cursorName vazio faria REPORT FORM renderizar preview branco"
            "${indent}*   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro)."
            "${indent}IF RECCOUNT(""$cursorName"") = 0"
            "${indent}    THIS.this_cMensagemErro = ""Nenhum registro encontrado com os filtros informados."""
            "${indent}    $flagName = .F."
            "${indent}ELSE"
            "${indent}    $flagName = .T."
            "${indent}ENDIF"
        )
        $newLinhas += $guardLines
        $treatedFlagLines[$i] = $true

        Add-Correcao -Tipo "AUTO-167-RECCOUNT-GUARD-INJETADO" -Linha ($i + 1) `
            -Original "$($linha.Trim()) (cursor=$cursorName)" `
            -Corrigido "Envolvido em IF RECCOUNT(""$cursorName"")=0 / this_cMensagemErro+$flagName=.F. / ELSE / $flagName=.T. / ENDIF" `
            -Descricao "Pattern #167: em $currentProc, injetado guard de cursor vazio para $cursorName. Sem esse guard, PrepararDados retorna .T. com cursor vazio -> REPORT FORM preview branco sem mensagem. Origem: Erro115 (2026-08-13, sigrecopBO)."

        Write-Host "[Pattern #167] Linha $($i + 1): $currentProc - envolvido $flagName=.T. em IF RECCOUNT(""$cursorName"")=0/ELSE" -ForegroundColor Green
        $injectedCount++
    }

    if ($injectedCount -gt 0) {
        return $newLinhas
    }
    return $Linhas
}

function Corrigir-UsuarPublicNaoDeclarado {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: file eh Form*.prg com AS FormBase
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+Form\w+\s+AS\s+FormBase\b') {
        return $Linhas
    }

    # Guard 2: form usa AddObject com uma das classes legado wrapper
    $rxAddObj = [regex]'(?i)AddObject\s*\(\s*[^,]+,\s*"(clsconta|clstitulo|clsproduto|clsplano)"\s*\)'
    if (-not $rxAddObj.IsMatch($conteudo)) {
        return $Linhas
    }

    # Guard 3: config.prg NAO declara Usuar como PUBLIC (nem faz assignment Usuar = ...)
    $configPath = Join-Path (Get-RaizRepo4c) "projeto\app\start\config.prg"
    if (-not (Test-Path $configPath)) { return $Linhas }

    $configContent = Get-Content -Path $configPath -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
    if ($configContent) {
        # Aceita: `PUBLIC Usuar` (case-insensitive, comma-separated list OK)
        # OU: `Usuar = <algo>` (assignment)
        if ($configContent -match '(?im)^\s*PUBLIC\s+[^*]*\bUsuar\b' -or `
            $configContent -match '(?im)^\s*Usuar\s*=') {
            return $Linhas  # config.prg ja declara, skip
        }
    }

    # Localiza a linha do AddObject para reportar
    $linhaRef = 0
    $classeRef = ""
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $m = $rxAddObj.Match($Linhas[$i])
        if ($m.Success) {
            $linhaRef = $i + 1
            $classeRef = $m.Groups[1].Value
            break
        }
    }

    Write-Host "[Pattern #172] Linha $linhaRef : form usa $classeRef mas config.prg nao declara PUBLIC Usuar — sigacess funcoes falharao com Usuar undefined" -ForegroundColor Yellow
    Add-Correcao -Tipo "WARN-172-USUAR-NAO-DECLARADO" -Linha $linhaRef `
        -Original "AddObject(_, `"$classeRef`") em Form*.prg mas Usuar undefined em config.prg" `
        -Corrigido "(REVISAR MANUAL - adicionar em config.prg antes de CarregarSeExistir(sigacess.PRG): PUBLIC Usuar, Comando, gcTipoUsuario / Usuar = gc_4c_UsuarioLogado / Comando = '' / gcTipoUsuario = '')" `
        -Descricao "Pattern #172 WARN: $classeRef eh classe legado Fortyus. sigacess.PRG usa Usuar como fallback: `pUsu = Upper(Iif(Type([pUsu]) = [C], pUsu, Usuar))`. Se Usuar undefined, VFP9 dispara 'Variable USUAR is not found' que cascateia como 'Error instantiating the object GET_GRUPOVEN' (MESMA msg do Erro120/Pattern #171 mas causa raiz diferente). Fix sistemico em config.prg antes de carregar sigacess.PRG (ordem critica): declarar PUBLIC Usuar/Comando/gcTipoUsuario. Legacy sig.PRG:3 declara Public Usuar, Comando, gcLogoRel, gcCabRel, _Empr (padrao canonico). Dump binario VCTs mostra Usuar 2 refs. NAO muta form nem config.prg. Complementa Pattern #171. Origem: Erro121 (2026-08-19, FormCliente linha 240)."

    return $Linhas  # WARNING-only, nao muta
}

function Corrigir-SigacessPrgNaoCarregado {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: file eh Form*.prg com AS FormBase
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+Form\w+\s+AS\s+FormBase\b') {
        return $Linhas
    }

    # Guard 2: form usa AddObject com uma das classes legado wrapper
    # (clsconta/clstitulo/clsproduto/clsplano)
    $rxAddObj = [regex]'(?i)AddObject\s*\(\s*[^,]+,\s*"(clsconta|clstitulo|clsproduto|clsplano)"\s*\)'
    if (-not $rxAddObj.IsMatch($conteudo)) {
        return $Linhas
    }

    # Guard 3: config.prg NAO contem referencia a sigacess.PRG
    $configPath = Join-Path (Get-RaizRepo4c) "projeto\app\start\config.prg"
    if (-not (Test-Path $configPath)) { return $Linhas }

    $configContent = Get-Content -Path $configPath -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
    if ($configContent -and $configContent -match '(?i)sigacess\.PRG') {
        return $Linhas  # config.prg ja carrega, skip
    }

    # Localiza a linha do AddObject para reportar
    $linhaRef = 0
    $classeRef = ""
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $m = $rxAddObj.Match($Linhas[$i])
        if ($m.Success) {
            $linhaRef = $i + 1
            $classeRef = $m.Groups[1].Value
            break
        }
    }

    Write-Host "[Pattern #171] Linha $linhaRef : form usa clsconta/similar ($classeRef) mas config.prg nao carrega sigacess.PRG — instanciacao falhara em runtime" -ForegroundColor Yellow
    Add-Correcao -Tipo "WARN-171-SIGACESS-NAO-CARREGADO" -Linha $linhaRef `
        -Original "AddObject(_, `"$classeRef`") em Form*.prg mas sigacess.PRG ausente em config.prg" `
        -Corrigido "(REVISAR MANUAL - adicionar em config.prg apos utilitarios: CarregarSeExistir(gc_4c_CaminhoFramework + 'sigacess.PRG'))" `
        -Descricao "Pattern #171 WARN: $classeRef eh classe legado Fortyus cujos sub-controles (Get_grupoven/Get_conta/etc) herdam de fwget e chamam funcoes globais em sigacess.PRG (fAcessoCampos/fAcessoContab/fAcessoContas/fAcessoEmpresa/fAcessoGrupos/fAcessoMovInd/fAcessoMovmto/fAcessoProduto/fAcessoTitulo/fChecaAcesso/fChecaAcessoJOB/fRestritos). Sem essas funcoes em memoria, VFP9 estora 'Error instantiating the object GET_GRUPOVEN' (ou similar) ao runtime — erro aponta pra AddObject nao pra funcao ausente. Fix sistemico: adicionar em config.prg apos CarregarSeExistir(validators.prg): CarregarSeExistir(gc_4c_CaminhoFramework + 'sigacess.PRG'). NAO muta form nem config.prg (config.prg eh handcrafted). Complementa Pattern #170 (gc_4c_CaminhoFramework). Origem: Erro120 (2026-08-19, FormCliente linha 240)."

    return $Linhas  # WARNING-only, nao muta
}

function Corrigir-GcCaminhoBasePlusFramework {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex: gc_4c_CaminhoBase + "Framework\..." -> gc_4c_CaminhoFramework + "..."
    # Path errado: resolve para C:\4c\projeto\app\start\Framework\ (inexistente)
    # Path correto: gc_4c_CaminhoFramework aponta para C:\4c\Framework\ (via ..\..\..\)
    # Analogo ao Pattern #156 (reports\).
    $rxCaminho = [regex]'(?i)gc_4c_CaminhoBase\s*\+\s*"Framework\\'

    $novoLinhas = @()
    $corrigiu = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Skip comentarios (linha comeca com *)
        if ($linha -match '^\s*\*') {
            $novoLinhas += $linha
            continue
        }

        if ($rxCaminho.IsMatch($linha)) {
            $original = $linha
            $novaLinha = $rxCaminho.Replace($linha, 'gc_4c_CaminhoFramework + "')
            $novoLinhas += $novaLinha
            $corrigiu = $true
            Add-Correcao -Tipo "AUTO-170-CAMINHO-FRAMEWORK" -Linha ($i + 1) `
                -Original $original.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #170: gc_4c_CaminhoBase + 'Framework\\...' corrompe path (resolve para C:\\4c\\projeto\\app\\start\\Framework\\ inexistente). Substituido por gc_4c_CaminhoFramework (nova variavel global em config.prg apontando para C:\\4c\\Framework\\ via ..\\..\\..\\). Analogo Pattern #156 (reports\\). Origem: Erro119 (2026-08-19, FormCliente 'Class definition CLSCONTA is not found')."
            Write-Host "[Pattern #170] Linha $($i + 1): gc_4c_CaminhoBase + 'Framework\\' -> gc_4c_CaminhoFramework +" -ForegroundColor Green
        } else {
            $novoLinhas += $linha
        }
    }

    if ($corrigiu) {
        return $novoLinhas
    }
    return $Linhas
}

function Corrigir-CrSigCdPamNaoPopulado {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: file eh Form*.prg (nao BO, nao classe base)
    # Detectado via presenca de "DEFINE CLASS Form\w+ AS FormBase"
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+Form\w+\s+AS\s+FormBase\b') {
        return $Linhas
    }

    # Guard 2: file referencia crSigCdPam (via USED ou .coluna)
    $rxRef = [regex]'(?i)USED\s*\(\s*"crSigCdPam"\s*\)|crSigCdPam\.[A-Za-z_]\w*'
    if (-not $rxRef.IsMatch($conteudo)) {
        return $Linhas
    }

    # Guard 3: file NAO cria o cursor (evita false positive quando form popula sozinho)
    # Detecta 3 formas de popular:
    #   - CREATE CURSOR crSigCdPam
    #   - SELECT ... INTO CURSOR crSigCdPam
    #   - SQLEXEC(conn, sql, "crSigCdPam") — populacao direta como alias de resultado
    $rxCriaCursor = [regex]'(?i)CREATE\s+CURSOR\s+crSigCdPam\b|INTO\s+CURSOR\s+crSigCdPam\b|SQLEXEC\s*\([^)]*,\s*"crSigCdPam"\s*\)'
    if ($rxCriaCursor.IsMatch($conteudo)) {
        return $Linhas  # form ja popula, skip
    }

    # Guard 4: unica ref eh `USE IN crSigCdPam` (cleanup em Destroy — nao precisa criar)
    # Se TODAS as refs sao dentro de `IF USED("crSigCdPam") / USE IN crSigCdPam / ENDIF`, skip
    $refsCleanupOnly = $true
    foreach ($linha in $Linhas) {
        if ($rxRef.IsMatch($linha)) {
            # Se essa linha eh USED() ou USE IN, provavelmente cleanup — continua checando
            if ($linha -match '(?i)USE\s+IN\s+crSigCdPam' -or $linha -match '(?i)USED\s*\(\s*"crSigCdPam"\s*\)') {
                continue
            }
            # Qualquer outra ref (read de coluna, SELECT crSigCdPam para trabalhar) = uso real
            $refsCleanupOnly = $false
            break
        }
    }
    if ($refsCleanupOnly) {
        return $Linhas  # so cleanup, skip
    }

    # Guard 5: unica ref eh dentro de comentario (linha comeca com *)
    $refsComentarioOnly = $true
    foreach ($linha in $Linhas) {
        if ($rxRef.IsMatch($linha)) {
            $lstrip = $linha.TrimStart()
            if (-not $lstrip.StartsWith("*")) {
                $refsComentarioOnly = $false
                break
            }
        }
    }
    if ($refsComentarioOnly) {
        return $Linhas  # so comentario, skip
    }

    # Extrai o nome do BO via CREATEOBJECT("<name>BO")
    $rxBO = [regex]'(?i)CREATEOBJECT\s*\(\s*"(\w+BO)"\s*\)'
    $mBO = $rxBO.Match($conteudo)
    $nomeBO = if ($mBO.Success) { $mBO.Groups[1].Value } else { "(BO nao identificado)" }

    # Localiza primeira linha com ref para reportar
    $linhaRef = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($rxRef.IsMatch($Linhas[$i])) {
            $linhaRef = $i + 1
            break
        }
    }

    # Verifica se o BO (se identificado) tem CREATE/INTO CURSOR crSigCdPam
    # OU SQLEXEC populando o cursor. Nome da classe (ex: cliBO) pode estar
    # em qualquer arquivo (ex: ClienteBO.prg) entao buscamos DEFINE CLASS em todos *BO.prg.
    # Aceita as mesmas 3 formas de populacao do guard 3.
    $boPopula = $false
    if ($mBO.Success) {
        $classesDir = Join-Path (Get-RaizRepo4c) "projeto\app\classes"
        if (Test-Path $classesDir) {
            $rxDefine = [regex]"(?i)DEFINE\s+CLASS\s+$nomeBO\s+AS\s+"
            $boFiles = Get-ChildItem -Path $classesDir -Filter "*BO.prg" -ErrorAction SilentlyContinue
            foreach ($boFile in $boFiles) {
                if ($boFile.Name -match "\.bak$") { continue }
                $boContent = Get-Content -Path $boFile.FullName -Raw -Encoding UTF8 -ErrorAction SilentlyContinue
                if ($boContent -and $rxDefine.IsMatch($boContent)) {
                    # $rxCriaCursor ja cobre CREATE CURSOR, INTO CURSOR, e SQLEXEC
                    if ($rxCriaCursor.IsMatch($boContent)) {
                        $boPopula = $true
                    }
                    break  # achou a classe, para de procurar
                }
            }
        }
    }

    if ($boPopula) {
        return $Linhas  # BO ja popula, skip
    }

    # Emite WARNING
    Write-Host "[Pattern #169] Linha $linhaRef : form referencia crSigCdPam mas $nomeBO nao popula em Init() — form pode abrir em branco" -ForegroundColor Yellow
    Add-Correcao -Tipo "WARN-169-CRSIGCDPAM-NAO-POPULADO" -Linha $linhaRef `
        -Original "Form referencia crSigCdPam (linha $linhaRef); BO=$nomeBO" `
        -Corrigido "(REVISAR MANUAL - injetar em $nomeBO.Init() apos DODEFAULT bloco canonico Formsigatcrp.prg:1253-1281)" `
        -Descricao "Pattern #169 WARN: Form usa crSigCdPam (cursor global Fortyus) mas $nomeBO nao popula em Init(). Sistema legado pre-carregava no startup; migrado nao faz. Sem populacao, USED() retorna .F. -> form abre em branco silenciosamente (MsgAviso + loc_lSucesso=.T. pulando ConfigurarCabecalho). Fix: injetar em BO.Init() apos DODEFAULT o bloco SQLEXEC + INTO CURSOR READWRITE + fallback CREATE CURSOR + APPEND BLANK (padrao canonico Formsigatcrp.prg:1253-1281). Ajustar colunas conforme uso (GrPadClis/GrPadVens/GrPadCfos). Origem: Erro118 (2026-08-19, FormCliente/cliBO)."

    return $Linhas  # WARNING-only, nao muta
}

function Corrigir-ReportFormBackColorFlat {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard 1: arquivo eh Form*.prg herdando de FormBase
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+Form\w+\s+AS\s+FormBase\b') {
        return $Linhas
    }

    # Guard 2: se ja NAO tem `BackColor = RGB(192, 192, 192)` no arquivo, nao faz nada
    if ($conteudo -notmatch '(?i)BackColor\s*=\s*RGB\(\s*192\s*,\s*192\s*,\s*192\s*\)') {
        # Ainda emite warning se fundo_cad_1003.jpg ausente (case (b) isolado)
        if ($conteudo -notmatch '(?i)fundo_cad_1003\.jpg') {
            Write-Host "[Pattern #168] AVISO: forma REPORT sem 'fundo_cad_1003.jpg' — considerar injetar THIS.Picture no InicializarForm" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-168-MISSING-PICTURE" -Linha 0 `
                -Original "(sem fundo_cad_1003.jpg no arquivo)" `
                -Corrigido "(REVISAR MANUAL - injetar THIS.Picture no InicializarForm)" `
                -Descricao "Pattern #168 WARN: form REPORT canonico usa THIS.Picture = gc_4c_CaminhoIcones + 'fundo_cad_1003.jpg' no InicializarForm(). Sem essa injecao form abre com fundo default. Referencia: Formsigrecrf.prg:91."
        }
        return $Linhas
    }

    # Localizar a primeira PROCEDURE/PROTECTED PROCEDURE — BackColor a nivel de classe DEVE estar antes
    $primeiraProcIdx = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?PROCEDURE\s+\w+') {
            $primeiraProcIdx = $i
            break
        }
    }
    if ($primeiraProcIdx -lt 0) { return $Linhas }

    # Regex: BackColor no nivel de classe (indent baixo, sem `.` no prefixo, sem `Disabled`)
    # Aceita 0-7 espacos de indent (class-level tipico eh 4 espacos)
    # Rejeita: `.BackColor`, `.DisabledBackColor`, indent >= 8
    $rxBackColor = [regex]'(?i)^(\s{0,7})BackColor\s*=\s*RGB\(\s*192\s*,\s*192\s*,\s*192\s*\)\s*$'

    $novoLinhas = @()
    $removed = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]

        # Se estamos dentro do bloco de propriedades (antes da primeira PROCEDURE) e linha bate
        if ($i -lt $primeiraProcIdx -and $rxBackColor.IsMatch($linha)) {
            $removed = $true
            Add-Correcao -Tipo "AUTO-168-FORM-BACKCOLOR-REMOVIDO" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido "(linha removida)" `
                -Descricao "Pattern #168: Form REPORT com BackColor = RGB(192,192,192) no DEFINE CLASS removido. Canonico herda default do FormBase e sobrepoe fundo textura via THIS.Picture no InicializarForm. Origem: Erro117 (2026-08-18, Formsigredtv 'Demonstrativo')."
            Write-Host "[Pattern #168] Linha $($i + 1): BackColor = RGB(192,192,192) removida (nivel de classe)" -ForegroundColor Green
            continue  # nao adiciona a linha
        }

        $novoLinhas += $linha
    }

    if ($removed) {
        # Warning se fundo_cad_1003.jpg tambem ausente (caso (b) do bug)
        if ($conteudo -notmatch '(?i)fundo_cad_1003\.jpg') {
            Write-Host "[Pattern #168] AVISO: BackColor removida mas 'fundo_cad_1003.jpg' AUSENTE — injetar THIS.Picture manualmente no InicializarForm" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-168-MISSING-PICTURE" -Linha 0 `
                -Original "(sem fundo_cad_1003.jpg apos remover BackColor)" `
                -Corrigido "(REVISAR MANUAL - injetar THIS.Picture no InicializarForm antes de AddObject)" `
                -Descricao "Pattern #168 WARN: apos remover BackColor RGB(192,192,192), form REPORT canonico ainda precisa de THIS.Picture = gc_4c_CaminhoIcones + 'fundo_cad_1003.jpg' no InicializarForm(). Referencia: Formsigrecrf.prg:91."
        }
        return $novoLinhas
    }

    return $Linhas
}

function Corrigir-RelatorioBaseTrioMetodosAusentes {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard: apenas BOs que herdam de RelatorioBase
    if ($conteudo -notmatch '(?i)DEFINE\s+CLASS\s+(\w+)\s+AS\s+RelatorioBase\b') {
        return $Linhas
    }
    $className = $matches[1]

    # --- FASE 1: Normalizar this_cArquivoRelatorio (nome-base canonico) ---
    # ERRADO (variantes):
    #   this_cArquivoRelatorio = gc_4c_CaminhoReports + "relsigrectc.frx"
    #   this_cArquivoRelatorio = gc_4c_CaminhoReports + "SigReCtc.frx"
    #   this_cArquivoRelatorio = "SigReCtc.frx"
    # CORRETO:
    #   this_cArquivoRelatorio = "SigReCtc"  (nome-base do FRX legado, sem path, sem ext)
    $rxArqInline = [regex]'(?i)^(\s*(?:THIS\.)?this_cArquivoRelatorio\s*=\s*)gc_4c_CaminhoReports\s*\+\s*"([^"]+?)(?:\.frx)?"'
    $rxArqExt    = [regex]'(?i)^(\s*(?:THIS\.)?this_cArquivoRelatorio\s*=\s*)"([^"\\/:]+?)\.frx"'

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*\*') { continue }  # skip comentarios

        $mArq = $rxArqInline.Match($linha)
        if ($mArq.Success) {
            $prefix = $mArq.Groups[1].Value
            $base   = $mArq.Groups[2].Value
            # Strip leading "rel" se presente (bug tipico: "relsigrectc" -> deveria ser "SigReCtc")
            # Nao vamos alterar case aqui — deixar como veio (Windows FS eh case-insensitive)
            # Apenas removemos path prefix e .frx
            $novaLinha = $prefix + '"' + $base + '"'
            $Linhas[$i] = $novaLinha
            Add-Correcao -Tipo "AUTO-167-ARQREL-NORMALIZADO" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #167: this_cArquivoRelatorio normalizado para nome-base canonico (sem gc_4c_CaminhoReports prefix, sem .frx). REPORT FORM concatena o prefixo dentro do metodo. Ver sigrecrfBO."
            Write-Host "[Pattern #167] Linha $($i + 1): this_cArquivoRelatorio normalizado para `"$base`"" -ForegroundColor Green
            continue
        }

        $mArq2 = $rxArqExt.Match($linha)
        if ($mArq2.Success) {
            $prefix = $mArq2.Groups[1].Value
            $base   = $mArq2.Groups[2].Value
            $novaLinha = $prefix + '"' + $base + '"'
            $Linhas[$i] = $novaLinha
            Add-Correcao -Tipo "AUTO-167-ARQREL-STRIP-FRX" -Linha ($i + 1) `
                -Original $linha.Trim() `
                -Corrigido $novaLinha.Trim() `
                -Descricao "Pattern #167: this_cArquivoRelatorio strip .frx (canonical eh nome-base sem extensao). Ver sigrecrfBO."
            Write-Host "[Pattern #167] Linha $($i + 1): strip .frx" -ForegroundColor Green
        }
    }

    # --- FASE 2: Injetar metodos ausentes do trio Visualizar/Imprimir/GerarExcel ---
    # Refresh conteudo apos Fase 1
    $conteudo = $Linhas -join "`n"

    $trio = @("Visualizar", "Imprimir", "GerarExcel")
    $ausentes = @()
    foreach ($metodo in $trio) {
        $rxMetodo = [regex]"(?im)^\s*PROCEDURE\s+$metodo\s*\("
        if (-not $rxMetodo.IsMatch($conteudo)) {
            $ausentes += $metodo
        }
    }

    if ($ausentes.Count -eq 0) { return $Linhas }  # nada a fazer

    # Deriva nome-base para o filename XLS (usado em GerarExcel)
    # Preferir o proprio nome da classe strip "BO" — ex: sigrectcBO -> SigReCtc
    $baseExcel = $className -replace '(?i)BO$', ''
    # Se todo lower-case, fica lower — nao tentar re-caser (Windows FS case-insensitive)

    # Localizar o ENDDEFINE (ultima ocorrencia, no fim do arquivo)
    $endDefineIdx = -1
    for ($i = $Linhas.Count - 1; $i -ge 0; $i--) {
        if ($Linhas[$i] -match '(?i)^\s*ENDDEFINE\s*$') {
            $endDefineIdx = $i
            break
        }
    }
    if ($endDefineIdx -lt 0) {
        Write-Host "[Pattern #167] AVISO: ENDDEFINE nao encontrado — nao injetando metodos" -ForegroundColor Yellow
        return $Linhas
    }

    # Construir os stubs
    $stubs = @()
    $stubs += ""

    foreach ($metodo in $ausentes) {
        $stubs += "    *--------------------------------------------------------------------------"
        switch ($metodo) {
            "Visualizar" {
                $stubs += "    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)"
                $stubs += "    *--------------------------------------------------------------------------"
                $stubs += "    PROCEDURE Visualizar()"
                $stubs += "        LOCAL loc_lSucesso, loc_oErro"
                $stubs += "        loc_lSucesso = .F."
                $stubs += "        TRY"
                $stubs += "            IF THIS.PrepararDados()"
                $stubs += "                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0"
                $stubs += "                    SELECT (THIS.this_cCursorDados)"
                $stubs += "                    GO TOP"
                $stubs += "                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;"
                $stubs += "                        PREVIEW NOCONSOLE"
                $stubs += "                    loc_lSucesso = .T."
                $stubs += "                ELSE"
                $stubs += "                    THIS.this_cMensagemErro = `"Nenhum registro encontrado com os filtros informados.`""
                $stubs += "                ENDIF"
                $stubs += "            ENDIF"
                $stubs += "        CATCH TO loc_oErro"
                $stubs += "            MsgErro(loc_oErro.Message, `"Visualizar`")"
                $stubs += "            THIS.this_cMensagemErro = loc_oErro.Message"
                $stubs += "        ENDTRY"
                $stubs += "        RETURN loc_lSucesso"
                $stubs += "    ENDPROC"
            }
            "Imprimir" {
                $stubs += "    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)"
                $stubs += "    *--------------------------------------------------------------------------"
                $stubs += "    PROCEDURE Imprimir()"
                $stubs += "        LOCAL loc_lSucesso, loc_oErro"
                $stubs += "        loc_lSucesso = .F."
                $stubs += "        TRY"
                $stubs += "            IF THIS.PrepararDados()"
                $stubs += "                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0"
                $stubs += "                    SELECT (THIS.this_cCursorDados)"
                $stubs += "                    GO TOP"
                $stubs += "                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;"
                $stubs += "                        TO PRINTER PROMPT NOCONSOLE"
                $stubs += "                    loc_lSucesso = .T."
                $stubs += "                ELSE"
                $stubs += "                    THIS.this_cMensagemErro = `"Nenhum registro encontrado com os filtros informados.`""
                $stubs += "                ENDIF"
                $stubs += "            ENDIF"
                $stubs += "        CATCH TO loc_oErro"
                $stubs += "            MsgErro(loc_oErro.Message, `"Imprimir`")"
                $stubs += "            THIS.this_cMensagemErro = loc_oErro.Message"
                $stubs += "        ENDTRY"
                $stubs += "        RETURN loc_lSucesso"
                $stubs += "    ENDPROC"
            }
            "GerarExcel" {
                $stubs += "    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)"
                $stubs += "    *--------------------------------------------------------------------------"
                $stubs += "    PROCEDURE GerarExcel()"
                $stubs += "        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro"
                $stubs += "        loc_lSucesso = .F."
                $stubs += "        TRY"
                $stubs += "            IF THIS.PrepararDados()"
                $stubs += "                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0"
                $stubs += "                    SELECT (THIS.this_cCursorDados)"
                $stubs += "                    GO TOP"
                $stubs += "                    loc_cArquivo = SYS(5) + CURDIR() + `"$baseExcel`_`" + ;"
                $stubs += "                                   STRTRAN(DTOC(DATE()), `"/`", `"`") + `".xls`""
                $stubs += "                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;"
                $stubs += "                        TO FILE (loc_cArquivo) NOCONSOLE ASCII"
                $stubs += "                    IF FILE(loc_cArquivo)"
                $stubs += "                        MsgInfo(`"Arquivo gerado:`" + CHR(13) + loc_cArquivo, `"Excel`")"
                $stubs += "                    ENDIF"
                $stubs += "                    loc_lSucesso = .T."
                $stubs += "                ELSE"
                $stubs += "                    THIS.this_cMensagemErro = `"Nenhum registro encontrado com os filtros informados.`""
                $stubs += "                ENDIF"
                $stubs += "            ENDIF"
                $stubs += "        CATCH TO loc_oErro"
                $stubs += "            MsgErro(loc_oErro.Message, `"GerarExcel`")"
                $stubs += "            THIS.this_cMensagemErro = loc_oErro.Message"
                $stubs += "        ENDTRY"
                $stubs += "        RETURN loc_lSucesso"
                $stubs += "    ENDPROC"
            }
        }
        $stubs += ""
    }

    # Inserir stubs ANTES do ENDDEFINE
    $novoLinhas = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($i -eq $endDefineIdx) {
            $novoLinhas += $stubs
        }
        $novoLinhas += $Linhas[$i]
    }

    Add-Correcao -Tipo "AUTO-167-TRIO-INJETADO" -Linha ($endDefineIdx + 1) `
        -Original "$className AS RelatorioBase (faltando: $($ausentes -join ', '))" `
        -Corrigido "Injetado $($ausentes.Count) metodo(s) canonico(s) antes do ENDDEFINE" `
        -Descricao "Pattern #167: RelatorioBase nao provem Visualizar/Imprimir/GerarExcel — injetado stub canonico (sigrecrfBO template) para cada metodo ausente. Sem esses metodos, BtnVisualizarClick/BtnImprimirClick/BtnExcelClick do form disparam 'Property VISUALIZAR/IMPRIMIR/GERAREXCEL is not found'. Origem: Erro116 (2026-08-18, sigrectcBO)."

    Write-Host "[Pattern #167] $className : injetado $($ausentes.Count) metodo(s) [$($ausentes -join ', ')] antes do ENDDEFINE" -ForegroundColor Green

    return $novoLinhas
}

# =============================================================================
# Pattern #173 — Forms wrapper (clsconta/clstitulo/etc): botoes CRUD sem
#                validacao pre-acao (Erro132, 2026-08-21)
# =============================================================================
# WARNING-only. Detecta forms wrapper cujo BtnIncluir/BtnAlterar/BtnVisualizar/
# BtnExcluirClick chamam THIS.IrPara* sem uma chamada previa a
# THIS.ValidarPreAcao(). Nao muta — o helper canonico depende de convencoes
# especificas do form (nome do filtro, coluna do crSigCdPam, PGM do fChecaAcesso)
# que exigem contexto humano. Regra completa em migration-patterns.md #173.
function Corrigir-BtnCrudSemValidarPreAcao {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # Guard: apenas forms wrapper (que instanciam clsconta/clstitulo/clsproduto/clsplano)
    $rxWrapper = [regex]'(?im)\bAddObject\s*\(\s*"[^"]+"\s*,\s*"(clsconta|clstitulo|clsproduto|clsplano|clsauditor|clsfollowup)"'
    if (-not $rxWrapper.IsMatch($conteudo)) { return $Linhas }

    # Se o form ja tem ValidarPreAcao definido, provavelmente ja esta OK — nao warn
    # (pode ainda faltar em algum botao, mas evita ruido em forms ja adaptados)
    $rxHelperDefinido = [regex]'(?im)^\s*(PROTECTED\s+)?FUNCTION\s+ValidarPreAcao\s*\('
    $helperDefinido   = $rxHelperDefinido.IsMatch($conteudo)

    $rxProc     = [regex]'(?i)^\s*PROCEDURE\s+(Btn(Incluir|Alterar|Visualizar|Excluir)Click)\s*(\(|\s*$)'
    $rxEndProc  = [regex]'(?i)^\s*ENDPROC\s*$'
    $rxIrPara   = [regex]'(?i)\bTHIS\.IrPara\w+\s*\('
    $rxValidar  = [regex]'(?i)\bTHIS\.ValidarPreAcao\s*\('

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mProc = $rxProc.Match($Linhas[$i])
        if (-not $mProc.Success) { continue }

        $nomeProc = $mProc.Groups[1].Value

        # Encontrar limites da procedure
        $inicioBody = $i + 1
        $fimBody = $Linhas.Count - 1
        for ($j = $inicioBody; $j -lt $Linhas.Count; $j++) {
            if ($rxEndProc.IsMatch($Linhas[$j])) { $fimBody = $j - 1; break }
            # Nova PROCEDURE tambem encerra
            if ($j -gt $inicioBody -and $rxProc.IsMatch($Linhas[$j])) { $fimBody = $j - 1; break }
        }

        # Colecionar body
        $bodyLinhas = @()
        for ($k = $inicioBody; $k -le $fimBody; $k++) { $bodyLinhas += $Linhas[$k] }
        $body = $bodyLinhas -join "`n"

        # Precisa chamar IrPara* e NAO chamar ValidarPreAcao antes
        if (-not $rxIrPara.IsMatch($body)) { continue }
        if ($rxValidar.IsMatch($body)) { continue }

        $descricao = "Pattern #173: $nomeProc chama THIS.IrPara* sem chamada previa a THIS.ValidarPreAcao(). Form wrapper (clsconta/clstitulo/etc) deve re-executar validacoes portadas do Init legado (crSigCdPam populado, crSigCdGcr populado, Grupo definido e presente em crSigCdGcr, fChecaAcesso) antes de saltar para Dados. Ver FormCliente.prg:1985-2050 (helper canonico) + migration-patterns.md #173. Origem: Erro132 (2026-08-21)."
        if ($helperDefinido) {
            $acaoUpper = $mProc.Groups[2].Value.ToUpper()
            $descricao += ' NOTA: helper ValidarPreAcao ja existe no form — provavelmente basta adicionar IF !THIS.ValidarPreAcao("' + $acaoUpper + '") / RETURN / ENDIF antes do TRY.'
        }

        Add-Correcao -Tipo "WARN-173-BTNCRUD-SEM-VALIDACAO" -Linha ($i + 1) `
            -Original "PROCEDURE $nomeProc (sem THIS.ValidarPreAcao antes de IrPara*)" `
            -Corrigido "(warning-only — refactor manual: extrair helper ValidarPreAcao + chamar em cada botao CRUD)" `
            -Descricao $descricao

        Write-Host "[Pattern #173] Linha $($i + 1): $nomeProc chama IrPara* sem ValidarPreAcao" -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-ValidarPreAcaoFallbackSilencioso {
    # Pattern #174 (WARNING-only): detecta ValidarPreAcao com fallback silencioso
    # para THIS.this_cGrupo/similar (mascara intencao do usuario ao esvaziar filtro)
    # e chamadas THIS.cnt_4c_Conta.mLeDados(...) fora do wrapper ChamarMLeDadosSeguro
    # (dispara MessageBox nativo "Grupo Invalido" do clsconta legado quando grupo/cli vazios).
    # Origem: Erro136 (2026-08-25 FormCliente). Complementa Pattern #173.
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $conteudo = $Linhas -join "`n"

    # ---- DETECCAO 1: ValidarPreAcao com fallback silencioso ----
    # Guard: form deve ter ValidarPreAcao definido
    $rxHelperDefinido = [regex]'(?im)^\s*(PROTECTED\s+)?FUNCTION\s+ValidarPreAcao\s*\('
    if ($rxHelperDefinido.IsMatch($conteudo)) {
        # Padrao anti: IF EMPTY(loc_c<X>) / loc_c<X> = ALLTRIM(THIS.this_c<X>) / ENDIF
        # dentro de ValidarPreAcao (fallback silencioso)
        $rxFallback = [regex]'(?ims)FUNCTION\s+ValidarPreAcao\b.*?IF\s+EMPTY\s*\(\s*loc_c\w+\s*\).*?loc_c\w+\s*=\s*ALLTRIM\s*\(\s*THIS\.this_c\w+\s*\).*?ENDIF.*?ENDFUNC'
        if ($rxFallback.IsMatch($conteudo)) {
            # Achar linha aproximada do primeiro fallback
            $linhaFallback = 0
            for ($i = 0; $i -lt $Linhas.Count; $i++) {
                if ($Linhas[$i] -imatch '^\s*loc_c\w+\s*=\s*ALLTRIM\s*\(\s*THIS\.this_c\w+\s*\)') {
                    $linhaFallback = $i + 1
                    break
                }
            }

            $descricao = "Pattern #174: ValidarPreAcao contem fallback silencioso 'loc_cX = ALLTRIM(THIS.this_cX)' quando textbox de filtro esta vazio. Isso MASCARA a intencao do usuario ao limpar o campo — property guarda estado antigo (ex: grupo padrao carregado no Init) e a acao CRUD prossegue sem validacao, gravando registros no grupo antigo em memoria. REFACTOR: ler o textbox como fonte UNICA quando visivel; se vazio, MsgAviso 'Grupo Obrigatorio' + SetFocus + RETURN .F. Fallback para property/GrPadClis SO permitido quando textbox NAO existe (form aberto via Init parameter). Ver FormCliente.prg:1993-2054 (canonico). Complementa Pattern #173. Origem: Erro136 (2026-08-25)."

            Add-Correcao -Tipo "WARN-174-VALIDARPREACAO-FALLBACK-SILENCIOSO" -Linha $linhaFallback `
                -Original "ValidarPreAcao com 'loc_cX = ALLTRIM(THIS.this_cX)' fallback silencioso" `
                -Corrigido "(warning-only — refactor manual: textbox como fonte unica, msg de obrigatoriedade se vazio)" `
                -Descricao $descricao

            Write-Host "[Pattern #174] Linha $linhaFallback : ValidarPreAcao com fallback silencioso para property (mascara intencao do usuario)" -ForegroundColor Yellow
        }
    }

    # ---- DETECCAO 2: chamadas cnt_4c_Conta.mLeDados fora do wrapper ----
    # Guard: form deve instanciar clsconta (senao mLeDados nao aplicavel)
    $rxWrapper = [regex]'(?im)\bAddObject\s*\(\s*"[^"]+"\s*,\s*"(clsconta|clstitulo|clsproduto|clsplano)"'
    if (-not $rxWrapper.IsMatch($conteudo)) { return $Linhas }

    # Verificar se helper ChamarMLeDadosSeguro ja existe (indica que fix ja foi aplicado)
    $rxWrapperMLeDados = [regex]'(?im)^\s*(PROTECTED\s+)?FUNCTION\s+ChamarMLeDadosSeguro\s*\('
    $temWrapper = $rxWrapperMLeDados.IsMatch($conteudo)

    # Buscar chamadas cruas a mLeDados
    $rxMLeDadosCru = [regex]'(?i)THIS\.cnt_4c_Conta\.mLeDados\s*\('
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if (-not $rxMLeDadosCru.IsMatch($Linhas[$i])) { continue }

        # Se ha wrapper, so alertar as chamadas CRUAS (fora do wrapper)
        # Heuristica simples: linha imediatamente dentro da FUNCTION ChamarMLeDadosSeguro (5 linhas antes contem "FUNCTION ChamarMLeDadosSeguro")
        if ($temWrapper) {
            $inicioBusca = [Math]::Max(0, $i - 40)
            $contexto = ($Linhas[$inicioBusca..$i] -join "`n")
            if ($contexto -match '(?is)FUNCTION\s+ChamarMLeDadosSeguro') {
                # Verificar se ainda esta dentro da FUNCTION (nao passou por ENDFUNC ainda)
                $trecho = $Linhas[$inicioBusca..$i] -join "`n"
                $idxFn  = $trecho.IndexOf('FUNCTION ChamarMLeDadosSeguro', [System.StringComparison]::OrdinalIgnoreCase)
                $idxEnd = $trecho.LastIndexOf('ENDFUNC', [System.StringComparison]::OrdinalIgnoreCase)
                if ($idxFn -ge 0 -and ($idxEnd -lt 0 -or $idxEnd -lt $idxFn)) {
                    continue  # dentro do wrapper — chamada legitima
                }
            }
        }

        $descricao = "Pattern #174: THIS.cnt_4c_Conta.mLeDados(...) chamado DIRETAMENTE (fora do wrapper ChamarMLeDadosSeguro). Se grupo+cli forem vazios, clsconta legado dispara MessageBox nativo 'Grupo Invalido.' (nao suprimivel em teste automatizado). REFACTOR: substituir por THIS.ChamarMLeDadosSeguro(mesmos args). Wrapper resolve grupo do GrPadClis se vazio + seta pcEscolha=PROCURAR temporariamente para ativar gate silencioso do clsconta.mLeDados linha 895. Ver FormCliente.prg:2054-2088 (wrapper canonico). Complementa Pattern #173 e regra ValidarPreAcao fonte-unica. Origem: Erro136 (2026-08-25)."

        Add-Correcao -Tipo "WARN-174-MLEDADOS-CRU" -Linha ($i + 1) `
            -Original ("THIS.cnt_4c_Conta.mLeDados(...) direto: " + $Linhas[$i].Trim()) `
            -Corrigido "(warning-only — refactor manual: trocar por THIS.ChamarMLeDadosSeguro + criar wrapper se ausente)" `
            -Descricao $descricao

        Write-Host "[Pattern #174] Linha $($i + 1): THIS.cnt_4c_Conta.mLeDados(...) sem wrapper ChamarMLeDadosSeguro" -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-TextBoxSNInputMask {
    # Pattern #175: TextBox S/N (Sim/Nao) deve ter Format="M" + InputMask="S,N, "
    # Detecta bloco WITH ... TextBox / .MaxLength = 1 / ... / ENDWITH cuja proxima
    # AddObject("lbl_...", "Label") tenha .Caption = "(S/N)" e injeta as 2 props
    # antes do ENDWITH do TextBox.
    #
    # Legado sempre gera Format="M" + InputMask="S,N, " nesses campos (lista fixa
    # canonica VFP9 — apenas S, N e espaco sao aceitos, resto descartado). Migrador
    # atual gera apenas MaxLength=1 (limita tamanho, nao tipo).
    # Origem: Erro137 (2026-09-01 FormCargo — 12 TextBoxes S/N aceitavam qualquer char).
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # ---- FASE 1: mapear blocos AddObject("nome", "TextBox"/"Label") -> (inicioWith, endwith)
    $blocos = @()
    $rxAdd  = [regex]'(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"(TextBox|Label)"\s*\)'
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $m = $rxAdd.Match($Linhas[$i])
        if (-not $m.Success) { continue }

        $nome  = $m.Groups[1].Value
        $tipo  = $m.Groups[2].Value

        # Procurar o WITH correspondente nas proximas linhas
        $inicioWith = -1
        for ($j = $i + 1; $j -lt [Math]::Min($i + 5, $Linhas.Count); $j++) {
            if ($Linhas[$j] -imatch ('^\s*WITH\s+[\w\.]+\.' + [regex]::Escape($nome) + '\s*$')) {
                $inicioWith = $j
                break
            }
        }
        if ($inicioWith -lt 0) { continue }

        # Procurar o ENDWITH que fecha esse WITH (proximo ENDWITH balanceado)
        $endwith = -1
        $depth = 1
        for ($j = $inicioWith + 1; $j -lt $Linhas.Count; $j++) {
            if ($Linhas[$j] -imatch '^\s*WITH\s+')    { $depth++ }
            if ($Linhas[$j] -imatch '^\s*ENDWITH\s*$'){ $depth--; if ($depth -eq 0) { $endwith = $j; break } }
        }
        if ($endwith -lt 0) { continue }

        $blocos += [PSCustomObject]@{
            Idx        = $i          # linha do AddObject
            Nome       = $nome
            Tipo       = $tipo
            InicioWith = $inicioWith # linha do WITH
            Endwith    = $endwith    # linha do ENDWITH
        }
    }

    # ---- FASE 2: para cada TextBox com MaxLength=1, checar se proximo bloco eh Label com "(S/N)"
    $offsetAcumulado = 0
    for ($k = 0; $k -lt $blocos.Count; $k++) {
        $b = $blocos[$k]
        if ($b.Tipo -ne 'TextBox') { continue }

        # Coletar corpo do WITH (linhas entre InicioWith+1 e Endwith-1)
        $iniAtual = $b.InicioWith + $offsetAcumulado
        $fimAtual = $b.Endwith    + $offsetAcumulado

        $corpo = $Linhas[($iniAtual + 1)..($fimAtual - 1)] -join "`n"

        # Guard 1: TextBox precisa ter .MaxLength = 1
        if ($corpo -notmatch '(?im)^\s*\.MaxLength\s*=\s*1\s*$') { continue }

        # Guard 2: TextBox NAO pode ja ter .Format = "M" ou .InputMask que contenha S,N (idempotente)
        if ($corpo -match '(?im)\.Format\s*=\s*"M"' -or
            $corpo -match '(?im)\.InputMask\s*=\s*"S\s*,\s*N') {
            continue
        }

        # Encontrar proximo bloco (deve ser Label vizinha)
        if ($k + 1 -ge $blocos.Count) { continue }
        $labelBloco = $blocos[$k + 1]
        if ($labelBloco.Tipo -ne 'Label') { continue }

        # Guard 3: gap entre ENDWITH do TextBox e AddObject da Label deve ser pequeno (< 5 linhas)
        if (($labelBloco.Idx - $b.Endwith) -gt 5) { continue }

        # Ler corpo da Label
        $labelIni = $labelBloco.InicioWith + $offsetAcumulado
        $labelFim = $labelBloco.Endwith    + $offsetAcumulado
        if ($labelFim -le $labelIni) { continue }
        $corpoLabel = $Linhas[($labelIni + 1)..($labelFim - 1)] -join "`n"

        # Guard 4: Label precisa ter .Caption = "(S/N)" exato
        if ($corpoLabel -notmatch '(?im)^\s*\.Caption\s*=\s*"\(S/N\)"\s*$') { continue }

        # ---- Injetar .Format = "M" + .InputMask = "S,N, " antes do ENDWITH do TextBox
        # Preservar indentacao das linhas do corpo (usar mesma indent do .MaxLength)
        $linhaMaxLength = ""
        for ($j = $iniAtual + 1; $j -lt $fimAtual; $j++) {
            if ($Linhas[$j] -imatch '^\s*\.MaxLength\s*=\s*1\s*$') {
                $linhaMaxLength = $Linhas[$j]
                break
            }
        }
        $indent = ($linhaMaxLength -replace '^(\s*)\..*$', '$1')
        if ([string]::IsNullOrEmpty($indent)) { $indent = "            " }

        $novasLinhas = @(
            "${indent}.Format        = ""M"""
            "${indent}.InputMask     = ""S,N, """
        )

        # Inserir ANTES do ENDWITH (na posicao fimAtual)
        $Linhas = $Linhas[0..($fimAtual - 1)] + $novasLinhas + $Linhas[$fimAtual..($Linhas.Count - 1)]

        $offsetAcumulado += $novasLinhas.Count

        $descricao = "Pattern #175: TextBox S/N (label vizinha '(S/N)') com apenas .MaxLength=1 aceita qualquer char. Injetados .Format=""M"" + .InputMask=""S,N, "" (lista fixa canonica VFP9: aceita S, N ou espaco; resto descartado silenciosamente). Legado sempre gera esse par (ex sigcdcar_form_codigo_fonte.txt Get_senha)."

        Add-Correcao -Tipo "AUTO-175-TEXTBOX-SN-INPUTMASK" -Linha ($b.InicioWith + 1) `
            -Original ("TextBox " + $b.Nome + " (S/N) sem Format=""M""/InputMask=""S,N, """) `
            -Corrigido "injetado .Format=""M"" + .InputMask=""S,N, "" antes do ENDWITH" `
            -Descricao $descricao

        Write-Host "[Pattern #175] Linha $($b.InicioWith + 1): TextBox $($b.Nome) — injetado Format='M' + InputMask='S,N, ' (S/N)" -ForegroundColor Green
    }

    return $Linhas
}

function Corrigir-ZapAppendCursorDadosCompartilhado {
    # Pattern #176: BO CRUD Buscar() com ZAP + APPEND FROM DBF("cursor_4c_DadosTmp")
    # em cursor_4c_Dados compartilhado preserva estrutura antiga (colunas NOT NULL
    # de outro BO); Erro138 quando abre FormCor apos FormCargo. Fix canonico:
    # USE IN cursor_4c_Dados + SQLEXEC direto (padrao CargoBO.Buscar:89).
    # Form.CarregarLista rebinda Grid.RecordSource + ControlSource + Header apos
    # Buscar — sem regressao de UX.
    # Origem: Erro138 (2026-09-01 CorBO — sequencia FormCargo -> FormCor).
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Deteccao: procurar `IF USED("cursor_4c_Dados")` seguido de bloco IF-THEN
    # com SQLEXEC("cursor_4c_DadosTmp") + SELECT cursor_4c_Dados + ZAP +
    # APPEND FROM DBF("cursor_4c_DadosTmp") + USE IN cursor_4c_DadosTmp + ELSE
    # + SQLEXEC("cursor_4c_Dados") + ENDIF.

    $rxIfUsed = [regex]'(?i)^\s*IF\s+USED\s*\(\s*"cursor_4c_Dados"\s*\)\s*$'
    $modificado = $false

    for ($i = 0; $i -lt $Linhas.Count - 1; $i++) {
        if (-not $rxIfUsed.IsMatch($Linhas[$i])) { continue }

        # Achar o ENDIF que fecha esse IF (balanceado)
        $endifIdx = -1
        $depth = 1
        for ($j = $i + 1; $j -lt $Linhas.Count; $j++) {
            $ln = $Linhas[$j]
            if ($ln -imatch '^\s*IF\s+')      { $depth++ }
            if ($ln -imatch '^\s*ENDIF\s*$')  { $depth--; if ($depth -eq 0) { $endifIdx = $j; break } }
        }
        if ($endifIdx -lt 0) { continue }

        $corpo = $Linhas[$i..$endifIdx] -join "`n"

        # Guard 1: bloco tem SQLEXEC("cursor_4c_DadosTmp") (Tmp cursor no THEN)
        if ($corpo -notmatch '(?is)SQLEXEC\s*\([^)]*,\s*"cursor_4c_DadosTmp"\s*\)') { continue }

        # Guard 2: bloco tem SELECT cursor_4c_Dados + ZAP
        if ($corpo -notmatch '(?im)^\s*SELECT\s+cursor_4c_Dados\s*$') { continue }
        if ($corpo -notmatch '(?im)^\s*ZAP\s*$') { continue }

        # Guard 3: bloco tem APPEND FROM DBF("cursor_4c_DadosTmp")
        if ($corpo -notmatch '(?is)APPEND\s+FROM\s+DBF\s*\(\s*"cursor_4c_DadosTmp"\s*\)') { continue }

        # Guard 4: bloco tem ELSE com SQLEXEC direto em "cursor_4c_Dados"
        # Flags ISM: (i)nsensitive + (s)ingle-line-dot + (m)ultiline (^/$ por linha)
        if ($corpo -notmatch '(?ism)^\s*ELSE\s*$.*?SQLEXEC\s*\([^)]*,\s*"cursor_4c_Dados"\s*\)') { continue }

        # Extrair linha do SQLEXEC direto do ELSE branch (fonte da variavel SQL + mensagem de erro)
        $sqlExecElseIdx = -1
        for ($j = $i + 1; $j -lt $endifIdx; $j++) {
            if ($Linhas[$j] -match '(?i)SQLEXEC\s*\([^)]*,\s*"cursor_4c_Dados"\s*\)') {
                $sqlExecElseIdx = $j
                break
            }
        }
        if ($sqlExecElseIdx -lt 0) { continue }

        # Extrair MostrarErro do ELSE branch (variante do erro; se ausente, gerar generico)
        $mostrarErroIdx = -1
        for ($j = $sqlExecElseIdx; $j -lt $endifIdx; $j++) {
            if ($Linhas[$j] -imatch '(?i)MostrarErro\s*\(') {
                $mostrarErroIdx = $j
                break
            }
        }
        $linhaMostrarErro = if ($mostrarErroIdx -ge 0) { $Linhas[$mostrarErroIdx] } `
                            else { '                        MostrarErro("Erro ao buscar:" + CHR(13) + CapturarErroSQL(), "Erro SQL")' }

        # Extrair a linha do SQLEXEC direto e MostrarErro; trim + re-indentar
        $sqlExecTrimmed    = $Linhas[$sqlExecElseIdx].TrimStart()
        $mostrarErroTrimmed = $linhaMostrarErro.TrimStart()

        # Indentacao base do bloco IF (mesmo padrao da linha IF USED)
        $indent = ($Linhas[$i] -replace '^(\s*)IF.*$', '$1')

        # Construir bloco de substituicao canonico
        $novoBloco = @(
            "${indent}IF USED(""cursor_4c_Dados"")"
            "${indent}    USE IN cursor_4c_Dados"
            "${indent}ENDIF"
            "${indent}${sqlExecTrimmed}"
            "${indent}IF loc_nResultado >= 0"
            "${indent}    loc_lSucesso = .T."
            "${indent}ELSE"
            "${indent}    ${mostrarErroTrimmed}"
            "${indent}ENDIF"
        )

        # Substituir linhas [i..endifIdx] pelo novo bloco
        $antes  = if ($i -gt 0) { $Linhas[0..($i - 1)] } else { @() }
        $depois = if ($endifIdx -lt $Linhas.Count - 1) { $Linhas[($endifIdx + 1)..($Linhas.Count - 1)] } else { @() }
        $novoTotal = @()
        $novoTotal += $antes
        $novoTotal += $novoBloco
        $novoTotal += $depois

        $descricao = "Pattern #176: BO CRUD Buscar() com ZAP+APPEND FROM DBF em cursor_4c_Dados compartilhado (163+ BOs) preserva estrutura antiga -> Erro138 'Field CCARGS does not accept null values' quando outro BO deixou coluna NOT NULL no cursor. Substituido por USE IN cursor_4c_Dados + SQLEXEC direto (padrao CargoBO.Buscar:89). Form.CarregarLista rebinda Grid.RecordSource + ControlSource + Header apos Buscar — sem regressao de UX."

        Add-Correcao -Tipo "AUTO-176-ZAP-APPEND-CURSOR-DADOS" -Linha ($i + 1) `
            -Original "IF USED(cursor_4c_Dados) / ... ZAP / APPEND FROM DBF(cursor_4c_DadosTmp) / ... ELSE / SQLEXEC(cursor_4c_Dados) / ENDIF" `
            -Corrigido "IF USED(cursor_4c_Dados) / USE IN / ENDIF / SQLEXEC(cursor_4c_Dados) direto (canonico)" `
            -Descricao $descricao

        Write-Host "[Pattern #176] Linha $($i + 1): substituido ZAP+APPEND por USE IN+SQLEXEC direto em cursor_4c_Dados" -ForegroundColor Green

        $Linhas = $novoTotal
        $modificado = $true
        # Reiniciar loop porque indices mudaram
        $i = 0
    }

    return $Linhas
}

function Corrigir-BOPropertyNaoDeclarada {
    # Pattern #177 v3 (otimizado 2026-09-01): detecta property
    # `THIS.this_oBusinessObject.this_<X>` usada no Form mas nao declarada em
    # `DEFINE CLASS <Xxx>BO`. Erro139 (`Property THIS_<X> is not found` no
    # MessageBox) mas o CATCH nao interrompe o fluxo — INSERT/UPDATE roda com
    # property default (nunca atribuida) e grava valor errado silenciosamente.
    # Nao muta pois renomear demanda contexto (decisao DB-vs-semantico +
    # refactor em Form + BO simultaneos).
    #
    # OTIMIZACOES v3 (pos-sweep global travava em forms grandes):
    # - Guard rapido #1: skip forms sem `this_oBusinessObject.this_` (evita
    #   I/O do BO + BusinessBase — maioria dos forms operacionais nao usa).
    # - Get-Content UNIFICADO: 1 leitura por BO (linhas + regex de DEFINE
    #   CLASS AS na mesma passagem). Antes: 2 Get-Content por BO na cadeia.
    # - Helper Get-VfpClassProperties inline no loop principal (elimina
    #   overhead de function call em PS 5.1).
    # - Guard rapido #2 na iteracao das linhas: `-like '*this_oBusinessObject*'`
    #   antes do regex custoso.
    #
    # Origem: Erro139 (2026-09-01 DepartamentoBO).
    # Otimizacao: 2026-09-01 pos sweep global travando em forms grandes.
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }

    # Guard: aplicavel apenas a Form*.prg (nao a BOs ou classes base)
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    # GUARD RAPIDO #1: skip form sem `this_oBusinessObject.this_` (evita I/O)
    $temPadrao = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -like '*this_oBusinessObject.this_*') { $temPadrao = $true; break }
    }
    if (-not $temPadrao) { return $Linhas }

    # Extrair nome do BO via CREATEOBJECT("<Xxx>BO") no Init do Form
    # Usa join apenas se guard #1 passou (join eh custoso em forms grandes)
    $conteudo = $Linhas -join "`n"
    $mBO = [regex]::Match($conteudo, '(?i)CREATEOBJECT\s*\(\s*"(\w+BO)"\s*\)')
    if (-not $mBO.Success) { return $Linhas }
    $nomeBO = $mBO.Groups[1].Value

    # Localizar arquivo do BO (busca em app/classes/)
    $dirClasses = Join-Path (Split-Path (Split-Path (Split-Path $Arquivo -Parent) -Parent) -Parent) "classes"
    $arqBO = Join-Path $dirClasses ($nomeBO + ".prg")
    if (-not (Test-Path $arqBO)) {
        # Nao ha BO local ou nome diferente — nao emite WARN (evita falso positivo)
        return $Linhas
    }

    # Regex pre-compiladas (compartilhadas por todas as iteracoes da cadeia)
    $rxDeclProc  = [regex]'(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+\w+'
    $rxEndProc   = [regex]'(?i)^\s*(ENDPROC|ENDFUNC)\s*$'
    $rxDeclProp  = [regex]'(?i)^\s*(this_\w+)\s*='
    $rxDefineAs  = [regex]'(?i)^\s*DEFINE\s+CLASS\s+\w+\s+AS\s+(\w+)'
    $intrinsicos = @{'custom'=$true;'form'=$true;'container'=$true;'commandbutton'=$true;'textbox'=$true;'label'=$true;'object'=$true;'session'=$true;'_screen'=$true}

    # Extrair properties do BO + toda a cadeia de heranca ate FormBase/Custom.
    # Uma unica leitura Get-Content por BO — extrai props + nome pai simultaneamente.
    $propsDeclaradas = @{}
    $arqsProcessados = @{}
    $arqAtual = $arqBO
    $safetyLoop = 0
    while (-not [string]::IsNullOrEmpty($arqAtual) -and (Test-Path $arqAtual) -and $safetyLoop -lt 8) {
        if ($arqsProcessados.ContainsKey($arqAtual.ToLower())) { break }
        $arqsProcessados[$arqAtual.ToLower()] = $true

        # UNICA leitura por BO
        $lnBO = Get-Content $arqAtual -Encoding UTF8
        $depth = 0
        $nomeParent = $null
        foreach ($linha in $lnBO) {
            # Detectar DEFINE CLASS AS <Parent> (uma vez por arquivo)
            if ($null -eq $nomeParent) {
                $mp = $rxDefineAs.Match($linha)
                if ($mp.Success) { $nomeParent = $mp.Groups[1].Value }
            }
            # Rastrear depth de PROC/FUNC
            if ($rxDeclProc.IsMatch($linha)) { $depth++; continue }
            if ($rxEndProc.IsMatch($linha))  { if ($depth -gt 0) { $depth-- }; continue }
            # Coletar property no nivel de classe
            if ($depth -eq 0) {
                $m = $rxDeclProp.Match($linha)
                if ($m.Success) {
                    $propsDeclaradas[$m.Groups[1].Value.ToLower()] = $true
                }
            }
        }

        # Descer na cadeia de heranca (ate encontrar classe intrinseca)
        if ([string]::IsNullOrEmpty($nomeParent)) { break }
        if ($intrinsicos.ContainsKey($nomeParent.ToLower())) { break }

        $arqAtual = Join-Path $dirClasses ($nomeParent.ToLower() + ".prg")
        $safetyLoop++
    }
    if ($propsDeclaradas.Count -eq 0) { return $Linhas }

    # Grep no Form por `THIS.this_oBusinessObject.this_<X>` — extrair (linha, nome)
    # GUARD RAPIDO #2: -like antes do regex custoso
    $rxUso = [regex]'(?i)THIS\.this_oBusinessObject\.(this_\w+)'
    $refsAusentes = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]
        # Guard rapido: skip linhas sem o padrao
        if ($ln -notlike '*this_oBusinessObject*') { continue }

        # Skip linhas de comentario (linha inicia com `*` ou `&&`)
        $trim = $ln.TrimStart()
        if ($trim.StartsWith("*") -or $trim.StartsWith("&&")) { continue }

        # Skip linhas dentro de comentario (padrao `THIS.foo && ...`) — verificar se a ref
        # aparece antes de `&&` (se && vem depois, ref eh codigo real)
        $matches = $rxUso.Matches($ln)
        foreach ($m in $matches) {
            $nomeProp = $m.Groups[1].Value.ToLower()
            if (-not $propsDeclaradas.ContainsKey($nomeProp)) {
                # Verificar se ref esta em posicao antes de "&&" na linha
                $posRef = $m.Index
                $posComentario = $ln.IndexOf("&&")
                if ($posComentario -gt 0 -and $posRef -gt $posComentario) { continue }

                $refsAusentes += [PSCustomObject]@{
                    Linha    = $i + 1
                    NomeProp = $m.Groups[1].Value
                    LinhaTxt = $ln.Trim()
                }
            }
        }
    }

    if ($refsAusentes.Count -eq 0) { return $Linhas }

    # De-duplicate por nome de property (reporta 1 warning por prop, primeira linha)
    $dedup = @{}
    foreach ($r in $refsAusentes) {
        if (-not $dedup.ContainsKey($r.NomeProp)) {
            $dedup[$r.NomeProp] = $r
        }
    }

    foreach ($nome in $dedup.Keys) {
        $r = $dedup[$nome]
        $descricao = "Pattern #177: Form usa 'THIS.this_oBusinessObject.$($r.NomeProp)' mas '$nomeBO' NAO declara '$($r.NomeProp)' no bloco DEFINE CLASS. Runtime dispara 'Property $($r.NomeProp.ToUpper()) is not found' em MessageBox — user clica OK/Continuar mas CATCH nao interrompe fluxo, INSERT/UPDATE prossegue com property default (nunca atribuida) e grava valor errado silenciosamente. REFACTOR: renomear no BO (preferir nome DB — espelhar coluna) OU no Form (menor mudanca). CUIDADO: refactor em pares (Form + BO simultaneos, ~4 sites no BO + ~2-6 no Form). Complementa CLAUDE.md 'Propriedades this_ DECLARAR com nome EXATO do uso'. Origem: Erro139 (2026-09-01 FormDepartamento — this_nChkSubs no Form vs this_nSubclaEncerr no BO)."

        Add-Correcao -Tipo "WARN-177-BO-PROP-NAO-DECLARADA" -Linha $r.Linha `
            -Original "THIS.this_oBusinessObject.$($r.NomeProp) usada em '$nomeArq' mas nao declarada em '$($nomeBO).prg'" `
            -Corrigido "(REVISAR MANUAL — refactor coordenado Form+BO: renomear property para nome consistente, preferir nome DB)" `
            -Descricao $descricao

        Write-Host "[Pattern #177] Linha $($r.Linha): property '$($r.NomeProp)' usada mas NAO declarada em $nomeBO — grava valor default silenciosamente" -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-ConfirmarDisabledModoExcluir {
    # Pattern #178: cmd_4c_Confirmar.Enabled = loc_l<Edit*> em HabilitarCampos
    # de Form CRUD desabilita o botao Confirmar quando BtnExcluirClick chama
    # HabilitarCampos(.F.) — user ve tela com registro mas nao consegue clicar
    # Confirmar. Fix canonico: injetar ` OR (THIS.this_cModoAtual = "EXCLUIR")`
    # no RHS da atribuicao. Confirmar habilitado em INCLUIR/ALTERAR (loc_lEdit*)
    # e tambem em EXCLUIR (campos readonly mas Confirmar precisa clicar).
    # Idempotente (skip se linha ja contem 'EXCLUIR').
    # Origem: Erro140 (2026-09-01, FormDepartamento — Confirmar disabled em modo EXCLUIR).
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Regex: <indent>...cmd_4c_Confirmar.Enabled = loc_l<Edit*><EOL>
    # Cobre variantes: loc_lEdit, loc_lEditar, loc_lEditando, loc_lEdita
    # Rejeita: linha ja contem "EXCLUIR" ou "OR" apos loc_l (evita re-aplicar)
    $rx = [regex]'(?i)^(\s*.*?cmd_4c_Confirmar\.Enabled\s*=\s*)(loc_lEdit\w*)\s*$'
    $modificados = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $m = $rx.Match($Linhas[$i])
        if (-not $m.Success) { continue }

        # Skip se linha ja contem "EXCLUIR" (idempotente)
        if ($Linhas[$i] -imatch '"EXCLUIR"') { continue }

        $prefix = $m.Groups[1].Value
        $flag   = $m.Groups[2].Value
        $nova   = "${prefix}${flag} OR (THIS.this_cModoAtual = ""EXCLUIR"")"

        Add-Correcao -Tipo "AUTO-178-CONFIRMAR-DISABLED-EXCLUIR" -Linha ($i + 1) `
            -Original $Linhas[$i].TrimEnd() `
            -Corrigido $nova.TrimEnd() `
            -Descricao "Pattern #178: cmd_4c_Confirmar.Enabled = $flag desabilita Confirmar em modo EXCLUIR (BtnExcluirClick chama HabilitarCampos(.F.) -> loc_l<Edit*>=.F. -> Confirmar disabled). Adicionado ' OR (THIS.this_cModoAtual = ""EXCLUIR"")' para manter Confirmar habilitado em modo EXCLUIR (campos ficam readonly mas Confirmar precisa clicar). Origem: Erro140 (2026-09-01 FormDepartamento)."

        $Linhas[$i] = $nova
        $modificados++
        Write-Host "[Pattern #178] Linha $($i + 1): Confirmar.Enabled com OR EXCLUIR (fix Erro140)" -ForegroundColor Green
    }

    return $Linhas
}

function Corrigir-FormWidthMenorQueSaida {
    # Pattern #179 (WARNING-only): Form CRUD (AS FormBase) com Width < 1000
    # E cnt_4c_Saida.Left = 917 -> Encerrar fica INVISIVEL (Left+Width=1007
    # transborda). Reporta para decisao manual: (a) Width=1000, (b) Left do
    # cnt_4c_Saida ajustado se form pequeno intencional.
    # Origem: Erro141 (2026-09-01 FormSrv Width=812 truncando Excluir+Encerrar).
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Guard 1: precisa herdar FormBase (Form CRUD)
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?im)^\s*DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase') { return $Linhas }

    # Guard 2: precisa ter cnt_4c_Saida.Left = 917 (padrao canonico do container Encerrar)
    if ($conteudo -notmatch '(?im)^\s*\.Left\s*=\s*917\s*$') { return $Linhas }

    # Extrai Width no bloco de propriedades da classe (antes da 1a PROCEDURE/FUNCTION)
    $widthLinha = -1
    $widthVal   = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -imatch '^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+') { break }
        # Nivel de classe: indent <= 8 espacos, sem . antes (nao eh property de sub-objeto)
        if ($Linhas[$i] -match '^\s{0,8}Width\s*=\s*(\d+)\s*$') {
            $widthLinha = $i + 1
            $widthVal   = [int]$Matches[1]
            break
        }
    }
    if ($widthVal -lt 0 -or $widthVal -ge 1000) { return $Linhas }

    $descricao = "Pattern #179: Form CRUD com Width=$widthVal < 1000 E cnt_4c_Saida.Left=917 -> cnt_4c_Saida termina em 917+90=1007 (fora do form). Container Encerrar e ultimos botoes do cnt_4c_Botoes ficam INVISIVEIS/CORTADOS. Fixes possiveis (decisao manual): (a) Ampliar Width para 1000 (padrao CRUD canonico) -- pode deixar espaco vazio a direita se form original pequeno; (b) Ajustar cnt_4c_Saida.Left para (Width-90) mantendo form pequeno -- viola CLAUDE.md #10 'Padrao Canonico Saida/Encerrar' que fixa Left=917. Preferir (a) — canonico universal. Origem: Erro141 (2026-09-01 FormSrv Width=812 truncando Excluir+Encerrar)."

    Add-Correcao -Tipo "WARN-179-FORM-WIDTH-MENOR-SAIDA" -Linha $widthLinha `
        -Original "Width = $widthVal (< 1000, cnt_4c_Saida.Left=917 transborda)" `
        -Corrigido "(REVISAR MANUAL - preferir Width=1000 padrao CRUD)" `
        -Descricao $descricao

    Write-Host "[Pattern #179] Linha ${widthLinha}: Width=$widthVal < 1000 com cnt_4c_Saida.Left=917 -> Encerrar invisivel" -ForegroundColor Yellow

    return $Linhas
}

function Corrigir-GridRecordSourceResetSemReconfig {
    # Pattern #180 v3 (otimizado 2026-09-01): Grid em CarregarLista faz
    # `RecordSource="" / ColumnCount=N / RecordSource="cursor" /
    # Column1.ControlSource="..." / ...` mas NAO re-configura Column.Width nem
    # Header1.Caption. RecordSource=""+re-set reseta essas propriedades para
    # default -> grid mostra "Header1" e widths padrao (Problema 48 CLAUDE.md).
    #
    # OTIMIZACAO v3:
    # - Pre-pass UNICA extrai TODAS as Column.Width + Header1.Caption de TODOS
    #   os grids do arquivo em cache indexado por (gridName, colN).
    # - Regex pre-compilada, sem [regex]::Escape em loop hot.
    # - Guard rapido via checagem string simples antes do regex custoso.
    #
    # Origem: Erro141 (2026-09-01 FormSrv grid Servicos + inner grid Produtos).
    # Otimizacao: 2026-09-01 pos-sweep parcial 84/165 travando em forms grandes.
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Guard rapido: se arquivo nao menciona ".grd_4c_" nem "RecordSource", skip
    # (evita processar 100+ forms sem grids CRUD)
    $temGrid = $false
    for ($k = 0; $k -lt $Linhas.Count; $k++) {
        if ($Linhas[$k] -like '*.grd_4c_*') { $temGrid = $true; break }
    }
    if (-not $temGrid) { return $Linhas }

    # Regex pre-compiladas (nao recompiladas em loop)
    $rxColOpen  = [regex]'(?i)^\s*WITH\s+\S+\.(grd_4c_\w+)\.Column(\d+)\s*$'
    $rxHdrOpen  = [regex]'(?i)^\s*WITH\s+\S+\.(grd_4c_\w+)\.Column(\d+)\.Header1\s*$'
    $rxEnd      = [regex]'(?i)^\s*ENDWITH\s*$'
    $rxWidthProp = [regex]'(?i)^\s*\.Width\s*=\s*(\d+)\s*$'
    $rxCaptionProp = [regex]'(?i)^\s*\.Caption\s*=\s*(.+?)\s*$'
    $rxReset    = [regex]'(?i)^(\s*)(.+?\.grd_4c_\w+)\.RecordSource\s*=\s*""\s*$'

    # PASSO 1: pre-pass unica extrai TODAS as properties de TODOS os grids
    # em cache. Chave: "<gridName>_ColumnN_Width" ou "<gridName>_ColumnN_Caption"
    $cache = @{}
    $curGrid = $null
    $curCol  = 0
    $curInHdr = $false
    for ($k = 0; $k -lt $Linhas.Count; $k++) {
        $ln = $Linhas[$k]

        # WITH ...grd_4c_X.ColumnN (bloco de coluna simples)
        $m = $rxColOpen.Match($ln)
        if ($m.Success) {
            $curGrid = $m.Groups[1].Value
            $curCol  = [int]$m.Groups[2].Value
            $curInHdr = $false
            continue
        }
        # WITH ...grd_4c_X.ColumnN.Header1 (bloco de header)
        $m = $rxHdrOpen.Match($ln)
        if ($m.Success) {
            $curGrid = $m.Groups[1].Value
            $curCol  = [int]$m.Groups[2].Value
            $curInHdr = $true
            continue
        }
        # ENDWITH: sai do bloco atual
        if ($rxEnd.IsMatch($ln)) {
            $curGrid = $null
            $curCol  = 0
            $curInHdr = $false
            continue
        }
        # Dentro de bloco: capturar Width ou Caption
        if ($null -eq $curGrid) { continue }
        $baseKey = "${curGrid}_Column${curCol}"
        if ($curInHdr) {
            $mC = $rxCaptionProp.Match($ln)
            if ($mC.Success -and -not $cache.ContainsKey("${baseKey}_Caption")) {
                $cache["${baseKey}_Caption"] = $mC.Groups[1].Value
            }
        } else {
            $mW = $rxWidthProp.Match($ln)
            if ($mW.Success -and -not $cache.ContainsKey("${baseKey}_Width")) {
                $cache["${baseKey}_Width"] = [int]$mW.Groups[1].Value
            }
        }
    }

    # PASSO 2: detectar blocos RecordSource="" + re-set + ControlSource
    # e injetar re-config usando cache
    $modificados = 0
    for ($i = 0; $i -lt $Linhas.Count - 1; $i++) {
        # Guard rapido: pula linhas sem "RecordSource" antes do regex
        if ($Linhas[$i] -notlike '*RecordSource*') { continue }
        $mReset = $rxReset.Match($Linhas[$i])
        if (-not $mReset.Success) { continue }

        $indent    = $mReset.Groups[1].Value
        $gridPath  = $mReset.Groups[2].Value
        # Extrai apenas o nome do grid (grd_4c_XXX) para lookup no cache
        $mGridName = [regex]::Match($gridPath, '(?i)\.(grd_4c_\w+)$')
        if (-not $mGridName.Success) { continue }
        $gridName = $mGridName.Groups[1].Value

        # Pre-compila regex de ControlSource/Header/Width para ESSE gridPath
        # (uma unica vez por bloco detectado)
        $escapedPath = [regex]::Escape($gridPath)
        $rxCtrlSrc   = [regex]("(?i)^\s*" + $escapedPath + '\.Column(\d+)\.ControlSource\s*=')
        $rxReconfig  = [regex]("(?i)^\s*" + $escapedPath + '\.Column\d+\.(Header1\.Caption|Width)\s*=')
        $rxAnyPath   = [regex]("(?i)" + $escapedPath)

        # Fase 1: varrer 30 linhas SEM break — coletar ControlSource e detectar re-config
        $maxCol   = 0
        $jaTemReconfig = $false
        $ultimoControlSource = -1
        $ultimaLinhaRelacionada = -1
        $rangeMax = [Math]::Min($i + 30, $Linhas.Count)
        for ($j = $i + 1; $j -lt $rangeMax; $j++) {
            $ln = $Linhas[$j]
            # Guard rapido: se linha nao menciona "Column", skip regexes custosos
            if ($ln -notlike '*Column*') {
                if ($rxAnyPath.IsMatch($ln)) { $ultimaLinhaRelacionada = $j }
                continue
            }
            $mCS = $rxCtrlSrc.Match($ln)
            if ($mCS.Success) {
                $cn = [int]$mCS.Groups[1].Value
                if ($cn -gt $maxCol) { $maxCol = $cn }
                $ultimoControlSource = $j
                $ultimaLinhaRelacionada = $j
                continue
            }
            if ($rxReconfig.IsMatch($ln)) {
                $jaTemReconfig = $true
                $ultimaLinhaRelacionada = $j
                continue
            }
            if ($rxAnyPath.IsMatch($ln)) { $ultimaLinhaRelacionada = $j }
        }
        $endBloco = $ultimaLinhaRelacionada
        if ($ultimoControlSource -lt 0) { continue }
        if ($jaTemReconfig) { continue }  # idempotente

        # Extrai valores originais do cache (O(1) por coluna)
        $originais = @{}
        for ($col = 1; $col -le $maxCol; $col++) {
            $originais["Column${col}_Width"]   = $cache["${gridName}_Column${col}_Width"]
            $originais["Column${col}_Caption"] = $cache["${gridName}_Column${col}_Caption"]
        }

        # Constrói linhas de re-configuracao
        $novasLinhas = @()
        $novasLinhas += "${indent}*-- Re-configurar Column.Width e Header.Caption APOS RecordSource+ControlSource"
        $novasLinhas += "${indent}*-- (Problema 48 CLAUDE.md: RecordSource reseta essas propriedades para default)"
        $temValor = $false
        for ($col = 1; $col -le $maxCol; $col++) {
            $w = $originais["Column${col}_Width"]
            if ($null -ne $w) {
                $novasLinhas += "${indent}${gridPath}.Column${col}.Width = $w"
                $temValor = $true
            }
        }
        for ($col = 1; $col -le $maxCol; $col++) {
            $cap = $originais["Column${col}_Caption"]
            if ($null -ne $cap) {
                $novasLinhas += "${indent}${gridPath}.Column${col}.Header1.Caption = $cap"
                $temValor = $true
            }
        }
        if (-not $temValor) {
            # WARNING: nao achou valores originais
            $descricao = "Pattern #180: Grid $gridPath faz RecordSource='' + ColumnCount + ControlSource sem re-configurar Header1.Caption/Width -> grid mostra 'Header1' e widths default (Problema 48). Nao achei valores originais no arquivo (grid nao foi configurado inicialmente ou nomes diferentes). REVISAR MANUAL: adicionar linhas apos ControlSource com Column.Width e Header1.Caption esperados."
            Add-Correcao -Tipo "WARN-180-GRID-RECONFIG-AUSENTE" -Linha ($i + 1) `
                -Original "$gridPath.RecordSource reset sem re-config Header/Width" `
                -Corrigido "(REVISAR MANUAL - valores originais nao localizados no arquivo)" `
                -Descricao $descricao
            Write-Host "[Pattern #180] Linha $($i + 1): $gridPath sem re-config Header/Width (valores originais nao localizados)" -ForegroundColor Yellow
            continue
        }

        # Auto-injetar apos ultima linha ControlSource
        $antes  = if ($endBloco -gt 0) { $Linhas[0..$endBloco] } else { @($Linhas[0]) }
        $depois = if ($endBloco -lt $Linhas.Count - 1) { $Linhas[($endBloco + 1)..($Linhas.Count - 1)] } else { @() }
        $Linhas = @()
        $Linhas += $antes
        $Linhas += $novasLinhas
        $Linhas += $depois

        $descricao = "Pattern #180: Grid $gridPath faz RecordSource='' + re-set sem re-configurar Header1.Caption/Width -> grid mostra 'Header1' e widths default (Problema 48). Auto-injetadas $($novasLinhas.Count - 2) linhas com Column.Width e Header1.Caption extraidos do bloco de configuracao inicial do mesmo grid no arquivo. Origem: Erro141 (2026-09-01 FormSrv)."
        Add-Correcao -Tipo "AUTO-180-GRID-RECONFIG-HEADER-WIDTH" -Linha ($i + 1) `
            -Original "$gridPath.RecordSource reset sem re-config Header/Width" `
            -Corrigido "$($novasLinhas.Count - 2) linhas injetadas com valores originais" `
            -Descricao $descricao
        Write-Host "[Pattern #180] Linha $($i + 1): $gridPath re-config injetada ($($novasLinhas.Count - 2) linhas)" -ForegroundColor Green
        $modificados++
        # Nao restart o loop; endBloco+novasLinhas.Count desloca indices mas iteracao continua a partir de i+1
        $i = $endBloco + $novasLinhas.Count
    }

    return $Linhas
}

function Corrigir-PageFramePaginasWidthHardcoded {
    # Pattern #181: pgf_4c_Paginas.Width hardcoded < Form.Width -> botoes com
    # Left > PageFrame.Width ficam CORTADOS pela borda do PageFrame mesmo
    # estando dentro do Form.Width canonico. Fix `Form.Width = 1000` sozinho
    # (Pattern #179) nao resolve — precisa tambem ajustar PageFrame.Width.
    #
    # Auto-fix: substitui `.Width = <literal numerico < 1000>` por
    # `.Width = THIS.Width` no bloco WITH THIS.pgf_4c_Paginas (ou similar).
    # Guard: apenas em Form CRUD (`AS FormBase`). Idempotente.
    # Origem: Erro142 (2026-09-01 FormSrv PageFrame.Width=815 truncava botoes
    # apos fix inicial Form.Width=812->1000 nao resolver).
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Guard 1: precisa herdar FormBase (Form CRUD)
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?im)^\s*DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase') { return $Linhas }

    # Guard 2: precisa ter AddObject de pgf_4c_Paginas
    if ($conteudo -notmatch '(?im)AddObject\s*\(\s*"pgf_4c_Paginas"') { return $Linhas }

    # Detectar bloco WITH <alias>.pgf_4c_Paginas (WITH THIS.pgf_4c_Paginas ou
    # WITH loc_oPgf/similar apos loc_oPgf = THIS.pgf_4c_Paginas).
    # Estrategia: escanear linha a linha, quando entrar em WITH que envolve
    # pgf_4c_Paginas OU dentro de assignment direto THIS.pgf_4c_Paginas.Width =,
    # procurar linha `.Width = N` ou `THIS.pgf_4c_Paginas.Width = N` com N literal <1000.

    # v2: SEM tracking de aliases (evita falso positivo por reatribuicao de var
    # local). Detecta APENAS 2 formas seguras:
    # A) WITH THIS.pgf_4c_Paginas ... .Width = <N> ... ENDWITH (path literal)
    # B) THIS.pgf_4c_Paginas.Width = <N> (assignment direto)
    # Perde cobertura de forms que usam `loc_oPgf = THIS.pgf_4c_Paginas`, mas
    # elimina risco de mutar sub-PageFrames aninhados (FormCLC bug: loc_oPgf
    # era reatribuido para outro PageFrame na linha 1256).
    $modificados = 0
    $inBlocoPgf = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]

        # Detectar entrada em WITH THIS.pgf_4c_Paginas (path literal apenas)
        if ($ln -match '(?i)^\s*WITH\s+THIS\.pgf_4c_Paginas\s*$') {
            $inBlocoPgf = $true
            continue
        }
        # Sair em ENDWITH (nao tratamos WITH aninhado — se houver, primeiro
        # ENDWITH fecha o bloco pgf; casos raros e nao criticos)
        if ($inBlocoPgf -and $ln -match '(?i)^\s*ENDWITH\s*$') {
            $inBlocoPgf = $false
            continue
        }

        # Caso A: dentro de WITH THIS.pgf_4c_Paginas + `.Width = <N>` literal
        if ($inBlocoPgf) {
            $m = [regex]::Match($ln, '(?i)^(\s*)\.Width\s*=\s*(\d+)\s*$')
            if ($m.Success) {
                $indent = $m.Groups[1].Value
                $val    = [int]$m.Groups[2].Value
                if ($val -lt 1000) {
                    $novo = "${indent}.Width = THIS.Width"
                    $descricao = "Pattern #181: pgf_4c_Paginas.Width = $val < 1000 (hardcoded) trunca botoes/containers com Left > $val (ex: cnt_4c_Saida.Left=917) mesmo com Form.Width canonico. Substituido por `.Width = THIS.Width` (dinamico — sempre segue Form.Width). Origem: Erro142 (2026-09-01 FormSrv PageFrame.Width=815 truncava botoes)."
                    Add-Correcao -Tipo "AUTO-181-PGF-WIDTH-HARDCODED" -Linha ($i + 1) `
                        -Original ".Width = $val (hardcoded < 1000 em WITH pgf_4c_Paginas)" `
                        -Corrigido ".Width = THIS.Width (dinamico)" `
                        -Descricao $descricao
                    $Linhas[$i] = $novo
                    $modificados++
                    Write-Host "[Pattern #181] Linha $($i + 1): pgf_4c_Paginas.Width $val -> THIS.Width (Erro142)" -ForegroundColor Green
                }
            }
        }

        # Caso B: assignment direto THIS.pgf_4c_Paginas.Width = <N> literal
        $mDirect = [regex]::Match($ln, '(?i)^(\s*)THIS\.pgf_4c_Paginas\.Width\s*=\s*(\d+)\s*$')
        if ($mDirect.Success) {
            $indent = $mDirect.Groups[1].Value
            $val    = [int]$mDirect.Groups[2].Value
            if ($val -lt 1000) {
                $novo = "${indent}THIS.pgf_4c_Paginas.Width = THIS.Width"
                $descricao = "Pattern #181: THIS.pgf_4c_Paginas.Width = $val < 1000 (hardcoded direto) trunca botoes/containers com Left > $val mesmo com Form.Width canonico. Substituido por dinamico `THIS.Width`. Origem: Erro142 (2026-09-01 FormSrv)."
                Add-Correcao -Tipo "AUTO-181-PGF-WIDTH-HARDCODED" -Linha ($i + 1) `
                    -Original "THIS.pgf_4c_Paginas.Width = $val (hardcoded < 1000)" `
                    -Corrigido "THIS.pgf_4c_Paginas.Width = THIS.Width (dinamico)" `
                    -Descricao $descricao
                $Linhas[$i] = $novo
                $modificados++
                Write-Host "[Pattern #181] Linha $($i + 1): THIS.pgf_4c_Paginas.Width $val -> THIS.Width (Erro142)" -ForegroundColor Green
            }
        }
    }

    return $Linhas
}

function Corrigir-BotoesCrudLeftAbsoluto {
    # Pattern #182: Botoes CommandButton dentro de cnt_4c_Botoes e cnt_4c_Saida
    # recebem .Left = valor ABSOLUTO do container pai em vez da posicao RELATIVA
    # correta. Resultado: botao em posicao x = 542+542 = 1084 (Form.Width=1000)
    # — completamente fora da area visivel, INVISIVEL para o usuario.
    #
    # Valores canonicos RELATIVOS ao container:
    #   cmd_4c_Incluir    -> Left = 5
    #   cmd_4c_Visualizar -> Left = 80
    #   cmd_4c_Alterar    -> Left = 155
    #   cmd_4c_Excluir    -> Left = 230
    #   cmd_4c_Buscar     -> Left = 305
    #   cmd_4c_Encerrar   -> Left = 5 (dentro de cnt_4c_Saida)
    #
    # Auto-fix: substitui .Left = X incorreto pelo valor canonico dentro de cada
    # bloco WITH. Guard: apenas em Form CRUD (AS FormBase). Idempotente.
    # Origem: Erro143 (2026-09-03, 32 forms cadastros — sweep fix_buttons_left.ps1).
    #
    # v2 (2026-09-04, Erro145-v2): os offsets canonicos 5/80/155/230/305 assumem que
    # cnt_4c_Botoes contem APENAS os botoes CRUD padrao. Forms com botao EXTRA no
    # mesmo container (ex: Formacg tem cmd_4c_CopiarAcesso em Left=5, deslocando o
    # bloco CRUD para 152/227/302/377/452) sao legitimos — aplicar o canonico ali
    # empilha dois botoes em Left=5 e quebra o layout. Nesses casos: WARNING, nao muta.
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Guard: precisa herdar FormBase (Form CRUD)
    $conteudo = $Linhas -join "`n"
    if ($conteudo -notmatch '(?im)^\s*DEFINE\s+CLASS\s+\w+\s+AS\s+FormBase') { return $Linhas }

    # Guard v2: container com botao EXTRA -> offsets canonicos nao se aplicam
    $canonicos = @('cmd_4c_incluir','cmd_4c_visualizar','cmd_4c_consultar','cmd_4c_alterar',
                   'cmd_4c_excluir','cmd_4c_buscar','cmd_4c_encerrar')
    $botoesExtras = @()
    foreach ($m in [regex]::Matches($conteudo, '(?i)cnt_4c_Botoes\.AddObject\s*\(\s*"(cmd_4c_\w+)"')) {
        $nome = $m.Groups[1].Value
        if ($canonicos -notcontains $nome.ToLower()) { $botoesExtras += $nome }
    }
    if ($botoesExtras.Count -gt 0) {
        $extras = ($botoesExtras | Select-Object -Unique) -join ", "
        $descricao = "Pattern #182 v2 (Erro145-v2): cnt_4c_Botoes contem botao(oes) EXTRA ($extras) alem dos " +
            "CRUD canonicos, entao os offsets 5/80/155/230/305 NAO se aplicam — o bloco CRUD fica legitimamente " +
            "deslocado para abrir espaco. Auto-mutate SUPRIMIDO para nao empilhar dois botoes no mesmo Left e " +
            "quebrar o layout. REVISAR MANUAL: manter passo de 75px entre botoes e terminar o ultimo em Left " +
            "absoluto 917 (onde comeca cnt_4c_Saida). Ref Formacg: CopiarAcesso=5, Incluir=152, Visualizar=227, " +
            "Alterar=302, Excluir=377, Buscar=452 (container Left=390)."
        Add-Correcao -Tipo "WARN-182-CONTAINER-COM-BOTAO-EXTRA" -Linha 0 `
            -Original "cnt_4c_Botoes com botao extra: $extras" `
            -Corrigido "(auto-fix de Left suprimido — revisar posicoes manualmente)" `
            -Descricao $descricao
        Write-Host "[Pattern #182 WARN] cnt_4c_Botoes tem botao extra ($extras) - auto-fix de Left suprimido" -ForegroundColor Yellow
        return $Linhas
    }

    # Mapa de botao -> Left canonico RELATIVO
    $leftCanonico = @{
        'cmd_4c_Incluir'    = 5
        'cmd_4c_Visualizar' = 80
        'cmd_4c_Alterar'    = 155
        'cmd_4c_Excluir'    = 230
        'cmd_4c_Buscar'     = 305
        'cmd_4c_Encerrar'   = 5
    }

    # Threshold: Left > 50 indica valor absoluto copiado erroneamente
    # (valores canonicos sao todos <= 305; Left absoluto do container eh 542/917)
    $thresholdCrud     = 50   # para botoes CRUD (Incluir..Buscar)
    $thresholdEncerrar = 10   # para Encerrar (canonico = 5)

    $modificados = 0
    $botaoAtual  = ""   # nome do botao no WITH corrente
    $inWith      = $false

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]

        # Detectar entrada em WITH <...>.cnt_4c_Botoes|Saida.cmd_4c_<botao>
        # Erro501 (sweep 2026-10-06): antes aceitava QUALQUER caminho, inclusive
        # "WITH THIS.cmd_4c_Excluir" - botao direto no FORM, cujo Left eh relativo ao form
        # e nao ao container. No FormSigPrCar o Excluir foi de 330 para 230 e passou a
        # cobrir o Inserir (255..330). O pai imediato tem de ser o container canonico.
        $mWith = [regex]::Match($ln, '(?i)^\s*WITH\s+.*\.(cnt_4c_(?:Botoes|Saida))\.(cmd_4c_(?:Incluir|Visualizar|Alterar|Excluir|Buscar|Encerrar))\s*$')
        if ($mWith.Success) {
            # cmd_4c_Encerrar so em cnt_4c_Saida; os CRUD so em cnt_4c_Botoes
            $paiOk = if ($mWith.Groups[2].Value -match '(?i)Encerrar') { $mWith.Groups[1].Value -match '(?i)Saida' } else { $mWith.Groups[1].Value -match '(?i)Botoes' }
            if (-not $paiOk) { $inWith = $false; $botaoAtual = ""; continue }
            $mWith = [regex]::Match($ln, '(?i)\.(cmd_4c_\w+)\s*$')
            $botaoAtual = $mWith.Groups[1].Value.ToLower()
            # normalizar case para bater com hashtable (chave com maiuscula)
            foreach ($k in $leftCanonico.Keys) {
                if ($k.ToLower() -eq $botaoAtual) {
                    $botaoAtual = $k
                    break
                }
            }
            $inWith = $true
            continue
        }

        # Sair do WITH (ENDWITH fecha o bloco corrente)
        if ($inWith -and $ln -match '(?i)^\s*ENDWITH\s*$') {
            $inWith     = $false
            $botaoAtual = ""
            continue
        }

        # Dentro de WITH: detectar .Left = N
        if ($inWith -and $botaoAtual -ne "" -and $leftCanonico.ContainsKey($botaoAtual)) {
            $mLeft = [regex]::Match($ln, '(?i)^(\s*)\.Left\s*=\s*(\d+)\s*$')
            if ($mLeft.Success) {
                $indent    = $mLeft.Groups[1].Value
                $valAtual  = [int]$mLeft.Groups[2].Value
                $valCanon  = $leftCanonico[$botaoAtual]

                # Threshold por tipo de botao
                $threshold = if ($botaoAtual -eq 'cmd_4c_Encerrar') { $thresholdEncerrar } else { $thresholdCrud }

                if ($valAtual -ne $valCanon -and $valAtual -gt $threshold) {
                    $novo = "${indent}.Left = $valCanon"
                    $descricao = "Pattern #182 (Erro143): $botaoAtual.Left = $valAtual parece ser Left absoluto do container pai (>$threshold, deve ser relativo). Corrigido para Left canonico RELATIVO = $valCanon. Botao com Left absoluto fica em posicao $valAtual + offset_container, fora do form (Width=1000), INVISIVEL. Sweep 2026-09-03: 32 forms afetados."
                    Add-Correcao -Tipo "AUTO-182-BOTAO-LEFT-ABSOLUTO" -Linha ($i + 1) `
                        -Original ".Left = $valAtual (provavel Left absoluto do container — botao invisivel)" `
                        -Corrigido ".Left = $valCanon (Left relativo canonico para $botaoAtual)" `
                        -Descricao $descricao
                    $Linhas[$i] = $novo
                    $modificados++
                    Write-Host "[Pattern #182] Linha $($i + 1): $botaoAtual.Left $valAtual -> $valCanon (Erro143)" -ForegroundColor Green
                }
            }
        }
    }

    return $Linhas
}

function Corrigir-GridColumnCountEmCarregar {
    # Pattern #183: Grid.ColumnCount reatribuido em metodo Carregar* destrói AddObject.
    # Em VFP9, qualquer atribuicao a ColumnCount recria TODOS os objetos de coluna,
    # destruindo controles adicionados via AddObject (CheckBox, ComboBox, etc.).
    # Regra: ColumnCount deve ser definido APENAS em ConfigurarAba*/ConfigurarGrid*
    # durante inicializacao. Nos metodos Carregar*Aba/CarregarLista NAO reatribuir.
    #
    # WARNING-only. Origem: Erro144 (2026-09-03, Formacg — CheckBox sumia apos
    # carregar dados).
    #
    # ESCOPO ESTREITADO (2026-09-10): o dano documentado — destruir controles
    # criados com AddObject — so existe se a grade TIVER controles assim. O
    # detector antigo avisava em qualquer `ColumnCount =` dentro de Carregar*, e
    # a medicao mostrou 188 arquivos acusados para 20 com risco real: 89% de
    # falso positivo, que afogava os 20 que importam.
    #
    # O comentario antigo dizia "nao sabemos se ha AddObject sem analisar o form
    # inteiro" - mas a funcao RECEBE o arquivo inteiro em $Linhas. Basta olhar.
    #
    # Reatribuir ColumnCount numa grade sem AddObject tambem reseta larguras e
    # headers, mas isso ja eh coberto pelo pattern de RecordSource/reconfiguracao
    # - nao eh este o alarme.
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # Guard de escopo. O dano so ocorre sob TRES condicoes simultaneas, medidas
    # no VFP9 (2026-09-10):
    #   1. existe controle criado com AddObject em alguma Column
    #   2. ColumnCount recebe valor MENOR que o indice dessa coluna
    #      (mesmo valor ou valor maior NAO destroem nada - testado)
    #   3. a atribuicao acontece DEPOIS do AddObject na ordem de execucao
    #      (reduzir e voltar nao restaura o controle: a coluna volta com
    #       CurrentControl = "Text1")
    # Ignorar a ordem era o que sobrava de ruido: no FormFpo o idioma
    # "ColumnCount=3 / RecordSource / ColumnCount=5" roda ANTES dos AddObject,
    # dentro do mesmo Carregar*, e eh inofensivo.
    $maiorColComAdd = 0
    $ultimoAddObject = -1
    for ($z = 0; $z -lt $Linhas.Count; $z++) {
        if ($Linhas[$z] -match '(?i)\.Column(\d+)\.AddObject\s*\(') {
            $ultimoAddObject = $z
            if ([int]$Matches[1] -gt $maiorColComAdd) { $maiorColComAdd = [int]$Matches[1] }
        }
    }
    if ($maiorColComAdd -eq 0) { return $Linhas }

    $inCarregar  = $false
    $profWith    = 0  # profundidade de WITH blocks dentro do metodo

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]

        # Detectar inicio de metodo Carregar*
        if ($ln -match '(?i)^\s*(PROCEDURE|FUNCTION)\s+Carregar\w+') {
            $inCarregar = $true
            $profWith   = 0
            continue
        }

        # Detectar fim do metodo (ENDPROC/ENDFUNC ou novo PROCEDURE/FUNCTION)
        if ($inCarregar -and $ln -match '(?i)^\s*(ENDPROC|ENDFUNC|PROCEDURE|FUNCTION)\s') {
            $inCarregar = $false
            $profWith   = 0
            continue
        }

        if ($inCarregar) {
            # Rastrear profundidade de WITH para distinguir standalone vs .ColumnCount
            if ($ln -match '(?i)^\s*WITH\s+') { $profWith++ }
            if ($ln -match '(?i)^\s*ENDWITH\s*$') { $profWith-- }

            # Detectar standalone `var.ColumnCount = N` (nao `.ColumnCount` relativo)
            if ($profWith -eq 0 -and $ln -match '(?i)^\s*\w[\w.]*\.ColumnCount\s*=\s*(\d+)') {
                # so avisa se REDUZ abaixo da coluna do controle E vem depois do AddObject
                if ([int]$Matches[1] -ge $maiorColComAdd) { continue }
                if ($i -lt $ultimoAddObject) { continue }
                $descricao = "Pattern #183 (Erro144): ColumnCount reatribuido em metodo Carregar* (linha $($i + 1)). " +
                    "Em VFP9, qualquer atribuicao a ColumnCount recria TODOS os objetos de coluna, destruindo " +
                    "controles AddObject (CheckBox/ComboBox). Remover esta linha se ColumnCount ja foi definido " +
                    "em ConfigurarAba*/ConfigurarGrid* durante inicializacao. " +
                    "Adicionar protecao defensiva: PEMSTATUS(grid.ColumnN, 'controle', 5) antes de acessar."
                Add-Correcao -Tipo "WARN-183-COLUMNCOUNT-EM-CARREGAR" -Linha ($i + 1) `
                    -Original $ln.Trim() `
                    -Corrigido "(remover — ColumnCount ja definido em ConfigurarAba*)" `
                    -Descricao $descricao
                Write-Host "[Pattern #183 WARN] Linha $($i + 1): ColumnCount em Carregar* pode destruir AddObject" -ForegroundColor Yellow
            }
        }
    }

    return $Linhas
}

function Corrigir-GridEditavelCursorReadOnly {
    # Pattern #184 (Erro145-v2): Grid com coluna EDITAVEL (CheckBox/ComboBox via
    # AddObject + CurrentControl) ligado a cursor criado direto por SQLEXEC().
    # No VFP, cursor de SQL pass-through nasce SOMENTE-LEITURA: o controle embutido
    # RENDERIZA em todas as linhas (Sparse=.F.) mas a celula NUNCA entra em edicao —
    # clicar no CheckBox nao faz nada. O sintoma parece bug de Enabled/ReadOnly
    # (que estao corretos), o que faz perder horas no lugar errado.
    #
    # Fix canonico no BO (template CCJBO.prg:214):
    #   loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "<alias>Tmp")
    #   IF USED("<alias>") / USE IN <alias> / ENDIF
    #   SELECT * FROM <alias>Tmp INTO CURSOR <alias> READWRITE
    #   IF USED("<alias>Tmp") / USE IN <alias>Tmp / ENDIF
    #
    # COROLARIO (WARN #2): como o cursor passa a ser fechado/recriado, o Grid perde
    # o binding e reatribuir RecordSource reseta Column.Sparse/.CurrentControl/
    # .ReadOnly (alem de Width/Header1.Caption — Pattern #180). Nos metodos
    # Carregar* restaurar `.Sparse = .F.` + `.CurrentControl = "<controle>"` APOS o
    # rebind, e reaplicar o Habilitar*Grid(<editavel>) DEPOIS de todas as cargas
    # (HabilitarCampos(.T.) em BtnIncluirClick roda ANTES do rebind e eh descartado).
    #
    # WARNING-only: converter para READWRITE tem custo e so faz sentido quando a
    # coluna eh de fato editavel; a decisao (e quais colunas) exige contexto.
    # Origem: Erro145-v2 (2026-09-04, Formacg/acgBO).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }

    # Guard: aplicavel apenas a Form*.prg (o BO eh lido como arquivo secundario)
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    # GUARD RAPIDO: sem CurrentControl nao ha coluna editavel — evita todo o I/O
    $temCurrentControl = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -like '*CurrentControl*') { $temCurrentControl = $true; break }
    }
    if (-not $temCurrentControl) { return $Linhas }

    $rxVarGrid   = [regex]'(?i)^\s*(\w+)\s*=\s*[\w.]*\.(grd_4c_\w+)\s*$'
    $rxWith      = [regex]'(?i)^\s*WITH\s+(.+?)\s*$'
    $rxEndWith   = [regex]'(?i)^\s*ENDWITH\s*$'
    $rxProc      = [regex]'(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+(\w+)'
    $rxEndProc   = [regex]'(?i)^\s*(ENDPROC|ENDFUNC)\s*$'
    $rxRecSource = [regex]'(?i)^\s*([\w.]*?)\.?RecordSource\s*=\s*"(\w+)"'
    $rxCurrCtrl  = [regex]'(?i)^\s*([\w.]*?)\.?CurrentControl\s*=\s*"(\w+)"'

    $varParaGrid    = @{}   # variavel local -> grd_4c_X
    $gridsEditaveis = @{}   # grd_4c_X -> nome do controle embutido
    $aliasPorGrid   = @{}   # grd_4c_X -> hashtable alias -> linha
    $rebinds        = @()   # rebinds de RecordSource dentro de metodos Carregar*
    $withStack      = New-Object System.Collections.ArrayList
    $metodoAtual    = ""

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]

        $mp = $rxProc.Match($ln)
        if ($mp.Success) {
            $metodoAtual = $mp.Groups[3].Value
            $withStack.Clear()
            continue
        }
        if ($rxEndProc.IsMatch($ln)) { $metodoAtual = ""; $withStack.Clear(); continue }

        $mw = $rxWith.Match($ln)
        if ($mw.Success) { [void]$withStack.Add($mw.Groups[1].Value); continue }
        if ($rxEndWith.IsMatch($ln)) {
            if ($withStack.Count -gt 0) { $withStack.RemoveAt($withStack.Count - 1) }
            continue
        }

        $mv = $rxVarGrid.Match($ln)
        if ($mv.Success) {
            $varParaGrid[$mv.Groups[1].Value.ToLower()] = $mv.Groups[2].Value.ToLower()
            continue
        }

        # Resolve o grid a partir do prefixo da linha (ou do WITH ativo se vazio)
        $mc = $rxCurrCtrl.Match($ln)
        $mr = $rxRecSource.Match($ln)
        if (-not $mc.Success -and -not $mr.Success) { continue }

        $expr = if ($mc.Success) { $mc.Groups[1].Value } else { $mr.Groups[1].Value }
        if ([string]::IsNullOrWhiteSpace($expr) -and $withStack.Count -gt 0) {
            $expr = $withStack[$withStack.Count - 1]
        }
        $grid = $null
        if (-not [string]::IsNullOrWhiteSpace($expr)) {
            $mg = [regex]::Match($expr, '(?i)(grd_4c_\w+)')
            if ($mg.Success) {
                $grid = $mg.Groups[1].Value.ToLower()
            } else {
                $raiz = ($expr -split '\.')[0].ToLower()
                if ($varParaGrid.ContainsKey($raiz)) { $grid = $varParaGrid[$raiz] }
            }
        }
        if ($null -eq $grid) { continue }

        if ($mc.Success) {
            $gridsEditaveis[$grid] = $mc.Groups[2].Value
        } else {
            if (-not $aliasPorGrid.ContainsKey($grid)) { $aliasPorGrid[$grid] = @{} }
            $aliasPorGrid[$grid][$mr.Groups[2].Value] = ($i + 1)
            if ($metodoAtual -like 'Carregar*') {
                $rebinds += [PSCustomObject]@{ Grid = $grid; Alias = $mr.Groups[2].Value; Linha = ($i + 1); Metodo = $metodoAtual }
            }
        }
    }

    if ($gridsEditaveis.Count -eq 0) { return $Linhas }

    # --- WARN #2 (in-file): rebind em Carregar* sem restaurar Sparse/CurrentControl ---
    foreach ($rb in $rebinds) {
        if (-not $gridsEditaveis.ContainsKey($rb.Grid)) { continue }
        # So conta restauracao INCONDICIONAL: o CurrentControl dentro do bloco
        # defensivo `IF !PEMSTATUS(...)` roda apenas quando o controle foi destruido,
        # nao cobre o reset silencioso causado pelo proprio rebind de RecordSource.
        $restaurou = $false
        $depthIf   = 0
        for ($j = $rb.Linha; $j -lt $Linhas.Count; $j++) {
            if ($rxEndProc.IsMatch($Linhas[$j])) { break }
            if ($Linhas[$j] -match '(?i)^\s*IF\s') { $depthIf++ }
            elseif ($Linhas[$j] -match '(?i)^\s*ENDIF\s*$') { if ($depthIf -gt 0) { $depthIf-- } }
            elseif ($depthIf -eq 0 -and $Linhas[$j] -like '*CurrentControl*') { $restaurou = $true; break }
        }
        if ($restaurou) { continue }
        $ctrl = $gridsEditaveis[$rb.Grid]
        $descricao = "Pattern #184 (Erro145-v2): $($rb.Metodo) reatribui RecordSource do grid '$($rb.Grid)' " +
            "(coluna editavel, CurrentControl = '$ctrl') sem restaurar .Sparse/.CurrentControl depois. " +
            "Reatribuir RecordSource reseta Column.Sparse/.CurrentControl/.ReadOnly alem de Width/Header1.Caption " +
            "(Problema 48 / Pattern #180) — o CheckBox/ComboBox some ou para de aceitar clique. REVISAR MANUAL: " +
            "apos o bloco de ControlSource/Width adicionar .Sparse = .F. e .CurrentControl = '$ctrl', e reaplicar " +
            "Habilitar*Grid(<modo editavel>) DEPOIS de todas as cargas (nunca antes do rebind — seria descartado)."
        Add-Correcao -Tipo "WARN-184-REBIND-SEM-CURRENTCONTROL" -Linha $rb.Linha `
            -Original $Linhas[$rb.Linha - 1].Trim() `
            -Corrigido "(adicionar .Sparse = .F. + .CurrentControl = '$ctrl' apos o rebind)" `
            -Descricao $descricao
        Write-Host "[Pattern #184 WARN] Linha $($rb.Linha): rebind de $($rb.Grid) sem restaurar CurrentControl" -ForegroundColor Yellow
    }

    # --- WARN #1 (cross-file): alias de grid editavel criado por SQLEXEC sem READWRITE ---
    $conteudo = $Linhas -join "`n"
    $mBO = [regex]::Match($conteudo, '(?i)CREATEOBJECT\s*\(\s*"(\w+BO)"\s*\)')
    if (-not $mBO.Success) { return $Linhas }

    $dirClasses = Join-Path (Split-Path (Split-Path (Split-Path $Arquivo -Parent) -Parent) -Parent) "classes"
    $arqBO = Join-Path $dirClasses ($mBO.Groups[1].Value + ".prg")
    if (-not (Test-Path $arqBO)) { return $Linhas }

    $linhasBO = Get-Content $arqBO -Encoding UTF8
    $txtBO    = $linhasBO -join "`n"

    # Metodos do BO REALMENTE chamados pelo Form (+ 2 niveis de chamadas internas
    # THIS.<Metodo>() dentro deles). Sem esse filtro, SQLEXEC em metodo morto do
    # template CRUD (ex: FpoBO.Buscar, que o FormFpo nunca chama) gera falso
    # positivo. Origem do refinamento: revisao em lote 2026-09-04.
    $metodosChamados = @{}
    foreach ($m in [regex]::Matches($conteudo, '(?i)this_oBusinessObject\.(\w+)\s*\(')) {
        $metodosChamados[$m.Groups[1].Value.ToLower()] = $true
    }
    # Mapear metodo -> linhas do BO (para expandir chamadas internas e localizar SQLEXEC)
    $rxProcBO = [regex]'(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+(\w+)'
    $metodoDeLinha = New-Object string[] $linhasBO.Count
    $atual = ""
    for ($k = 0; $k -lt $linhasBO.Count; $k++) {
        $mm = $rxProcBO.Match($linhasBO[$k])
        if ($mm.Success) { $atual = $mm.Groups[3].Value.ToLower() }
        elseif ($linhasBO[$k] -match '(?i)^\s*(ENDPROC|ENDFUNC)\s*$') { $atual = "" }
        $metodoDeLinha[$k] = $atual
    }
    if ($metodosChamados.Count -gt 0) {
        for ($round = 1; $round -le 2; $round++) {
            $novos = @{}
            for ($k = 0; $k -lt $linhasBO.Count; $k++) {
                if (-not $metodosChamados.ContainsKey($metodoDeLinha[$k])) { continue }
                foreach ($m in [regex]::Matches($linhasBO[$k], '(?i)THIS\.(\w+)\s*\(')) {
                    $nm = $m.Groups[1].Value.ToLower()
                    if (-not $metodosChamados.ContainsKey($nm)) { $novos[$nm] = $true }
                }
            }
            if ($novos.Count -eq 0) { break }
            foreach ($nm in $novos.Keys) { $metodosChamados[$nm] = $true }
        }
    }

    # Aliases criados por SQLEXEC (3o argumento literal), restrito a metodos alcancaveis
    $sqlexecAlias = @{}
    for ($k = 0; $k -lt $linhasBO.Count; $k++) {
        if ($metodosChamados.Count -gt 0 -and -not $metodosChamados.ContainsKey($metodoDeLinha[$k])) { continue }
        foreach ($m in [regex]::Matches($linhasBO[$k], '(?i)SQLEXEC\s*\([^,()]+,[^,]+,\s*"(\w+)"')) {
            $sqlexecAlias[$m.Groups[1].Value.ToLower()] = $true
        }
    }
    # Aliases ja gravaveis: INTO CURSOR <x> ... READWRITE ou CREATE CURSOR <x>
    $gravavel = @{}
    foreach ($m in [regex]::Matches($txtBO, '(?i)INTO\s+CURSOR\s+(\w+)[^\r\n]*\bREADWRITE\b')) {
        $gravavel[$m.Groups[1].Value.ToLower()] = $true
    }
    foreach ($m in [regex]::Matches($txtBO, '(?i)CREATE\s+CURSOR\s+(\w+)')) {
        $gravavel[$m.Groups[1].Value.ToLower()] = $true
    }

    foreach ($g in $gridsEditaveis.Keys) {
        if (-not $aliasPorGrid.ContainsKey($g)) { continue }
        foreach ($alias in $aliasPorGrid[$g].Keys) {
            $ak = $alias.ToLower()
            if (-not $sqlexecAlias.ContainsKey($ak)) { continue }
            if ($gravavel.ContainsKey($ak)) { continue }
            $nLinha = $aliasPorGrid[$g][$alias]
            $ctrl   = $gridsEditaveis[$g]
            $descricao = "Pattern #184 (Erro145-v2): grid '$g' tem coluna EDITAVEL (CurrentControl = '$ctrl') ligada " +
                "ao cursor '$alias', que em $($mBO.Groups[1].Value).prg eh criado direto por SQLEXEC() sem conversao " +
                "READWRITE. Cursor de SQL pass-through nasce SOMENTE-LEITURA no VFP: o CheckBox/ComboBox RENDERIZA em " +
                "todas as linhas mas a celula NUNCA entra em edicao (clicar nao faz nada) — o sintoma parece bug de " +
                "Enabled/ReadOnly, que estao corretos. REVISAR MANUAL no BO: SQLEXEC em alias TEMPORARIO + " +
                "IF USED('$alias') / USE IN $alias / ENDIF + SELECT * FROM ${alias}Tmp INTO CURSOR $alias READWRITE + " +
                "USE IN ${alias}Tmp (template CCJBO.prg:214). Depois garantir restauracao de .Sparse/.CurrentControl " +
                "no rebind (ver WARN-184-REBIND-SEM-CURRENTCONTROL)."
            Add-Correcao -Tipo "WARN-184-CURSOR-SQLEXEC-READONLY" -Linha $nLinha `
                -Original $Linhas[$nLinha - 1].Trim() `
                -Corrigido "(no BO: converter '$alias' para READWRITE via SELECT ... INTO CURSOR $alias READWRITE)" `
                -Descricao $descricao
            Write-Host "[Pattern #184 WARN] Linha ${nLinha}: cursor '$alias' (grid editavel $g) eh read-only (SQLEXEC sem READWRITE)" -ForegroundColor Yellow
        }
    }

    return $Linhas
}

function Corrigir-GridCheckBoxSemToggleHandlers {
    # Pattern #185 (Erro146): CheckBox embutido em coluna de Grid NAO alterna pelo
    # binding nativo. Os forms legado Fortyus SUPRIMEM o toggle padrao (NoDefault em
    # Click/MouseDown) e alternam o valor por codigo no MouseUp/KeyPress, com REPLACE
    # direto no cursor + Refresh do grid.
    #
    # Migrar apenas o `When` (o gate de modo) deixa o CheckBox inerte: ele RENDERIZA
    # em todas as linhas (Sparse=.F.) e ate RECEBE FOCO, mas clicar ou teclar
    # Espaco/Enter nao muda nada. O sintoma parece bug de Enabled/Column.ReadOnly,
    # que estao corretos — por isso custa caro para diagnosticar.
    #
    # Template canonico (Formsigredtv.prg:963-1585 / Formacg.prg pos-Erro146):
    #   PROCEDURE Chk<X>KeyPress(par_nKeyCode, par_nShiftAltCtrl)
    #       IF INLIST(par_nKeyCode, 13, 32) ;
    #               AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR") ;
    #               AND USED("<cursor>") AND !EOF("<cursor>")
    #           REPLACE <cursor>.<campo> WITH IIF(<cursor>.<campo> = 0, 1, 0)
    #           THIS.<path>.<grid>.Refresh()
    #           NODEFAULT
    #       ENDIF
    #   ENDPROC
    #   Chk<X>MouseUp   -> THIS.Chk<X>KeyPress(13, 0) + NODEFAULT
    #   Chk<X>MouseDown -> NODEFAULT      (suprime o toggle nativo)
    #   Chk<X>Click     -> NODEFAULT      (idem — evita alternancia dupla)
    #
    # O gate de modo vai DENTRO do KeyPress, nao so no `When`: BINDEVENT descarta o
    # retorno do delegate, entao um `When` ligado por BINDEVENT nao bloqueia edicao.
    # PRE-REQUISITO: cursor READWRITE (Pattern #184) — senao o REPLACE estoura.
    #
    # WARNING-only: o handler precisa do nome do cursor, do campo e do caminho do
    # grid; e nem todo CheckBox de grid precisa do mecanismo manual (cursor local
    # gravavel com campo logico pode alternar nativamente, como o Grade.Seleciona
    # do proprio SIGCDACG). Decisao e implementacao exigem contexto.
    # Origem: Erro146 (2026-09-04, Formacg — user reportou "check box ainda nao
    # estao habilitados para marcar ou nao o acesso").
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }

    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    # GUARD RAPIDO: sem AddObject de CheckBox nao ha o que avisar
    $temChk = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -like '*"CheckBox"*' -and $Linhas[$i] -like '*AddObject*') { $temChk = $true; break }
    }
    if (-not $temChk) { return $Linhas }

    # 1) Coletar CheckBoxes adicionados a colunas de grid: nome -> linha do AddObject.
    #    Duas formas: direta (`<expr>.ColumnN.AddObject(...)`) e dentro de WITH
    #    (`WITH <expr>.ColumnN` / `.AddObject(...)`) — a segunda eh a usada no Formacg.
    $rxAddChk  = [regex]'(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"CheckBox"\s*\)'
    $rxWith    = [regex]'(?i)^\s*WITH\s+(.+?)\s*$'
    $rxEndWith = [regex]'(?i)^\s*ENDWITH\s*$'
    $chkEmColuna = @{}
    $withStack = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]
        $mw = $rxWith.Match($ln)
        if ($mw.Success) { [void]$withStack.Add($mw.Groups[1].Value); continue }
        if ($rxEndWith.IsMatch($ln)) {
            if ($withStack.Count -gt 0) { $withStack.RemoveAt($withStack.Count - 1) }
            continue
        }
        $m = $rxAddChk.Match($ln)
        if (-not $m.Success) { continue }
        # O alvo do AddObject eh uma coluna? Prefixo da propria linha ou o WITH ativo.
        $prefixo = $ln.Substring(0, $m.Index)
        $ehColuna = ($prefixo -match '(?i)Column\d+\s*\.\s*$')
        if (-not $ehColuna -and $prefixo -match '(?i)^\s*\.?\s*$' -and $withStack.Count -gt 0) {
            $ehColuna = ($withStack[$withStack.Count - 1] -match '(?i)Column\d+\s*$')
        }
        if ($ehColuna) { $chkEmColuna[$m.Groups[1].Value.ToLower()] = ($i + 1) }
    }
    if ($chkEmColuna.Count -eq 0) { return $Linhas }

    # 2) Manter apenas os que sao de fato o editor da celula (CurrentControl aponta p/ ele)
    $rxCurrCtrl = [regex]'(?i)\.CurrentControl\s*=\s*"(\w+)"'
    $ehCurrentControl = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        foreach ($m in $rxCurrCtrl.Matches($Linhas[$i])) {
            $ehCurrentControl[$m.Groups[1].Value.ToLower()] = $true
        }
    }

    # 3) Coletar eventos ja ligados por BINDEVENT para cada CheckBox
    #    BINDEVENT(<expr que termina no nome do chk>, "<Evento>", THIS, "<handler>")
    $rxBind = [regex]'(?i)BINDEVENT\s*\(\s*([\w.\(\)]+?)\s*,\s*"(\w+)"'
    $eventosPorChk = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        foreach ($m in $rxBind.Matches($Linhas[$i])) {
            $alvo = ($m.Groups[1].Value -split '\.')[-1].ToLower()
            if (-not $chkEmColuna.ContainsKey($alvo)) { continue }
            if (-not $eventosPorChk.ContainsKey($alvo)) { $eventosPorChk[$alvo] = @{} }
            $eventosPorChk[$alvo][$m.Groups[2].Value.ToLower()] = $true
        }
    }
    # Bindings feitos via helper (ex: THIS.BindToggleMarcas(<chk>)) tambem contam:
    # se o arquivo tem BINDEVENT de MouseUp/KeyPress sobre um parametro, nao da para
    # amarrar ao checkbox por regex — entao considera o helper como cobertura quando
    # ele recebe o checkbox como argumento.
    $rxHelper = [regex]'(?i)THIS\.\w+\s*\(\s*[\w.]*\.(\w+)\s*\)'
    $temHelperMouseUp = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)BINDEVENT\s*\(\s*par_\w+\s*,\s*"MouseUp"') { $temHelperMouseUp = $true; break }
    }
    if ($temHelperMouseUp) {
        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            foreach ($m in $rxHelper.Matches($Linhas[$i])) {
                $alvo = $m.Groups[1].Value.ToLower()
                if (-not $chkEmColuna.ContainsKey($alvo)) { continue }
                if (-not $eventosPorChk.ContainsKey($alvo)) { $eventosPorChk[$alvo] = @{} }
                $eventosPorChk[$alvo]['mouseup']   = $true
                $eventosPorChk[$alvo]['keypress']  = $true
                $eventosPorChk[$alvo]['mousedown'] = $true
                $eventosPorChk[$alvo]['click']     = $true
            }
        }
    }

    # 4) Emitir WARNING para cada CheckBox-editor sem o mecanismo de toggle
    foreach ($chk in $chkEmColuna.Keys) {
        if (-not $ehCurrentControl.ContainsKey($chk)) { continue }
        $eventos = if ($eventosPorChk.ContainsKey($chk)) { $eventosPorChk[$chk] } else { @{} }
        $faltando = @()
        foreach ($ev in @('keypress', 'mouseup', 'mousedown', 'click')) {
            if (-not $eventos.ContainsKey($ev)) { $faltando += $ev }
        }
        # MouseUp + KeyPress sao o par que efetivamente alterna; sem eles o checkbox
        # eh inerte. Se ambos existem, considera coberto (Click/MouseDown sao reforco).
        if ($eventos.ContainsKey('mouseup') -and $eventos.ContainsKey('keypress')) { continue }

        $nLinha = $chkEmColuna[$chk]
        $temWhen = $eventos.ContainsKey('when')
        $descricao = "Pattern #185 (Erro146): CheckBox '$chk' eh o CurrentControl de uma coluna de Grid mas " +
            "NAO tem os handlers de toggle (faltam: " + ($faltando -join ", ") + ")" +
            $(if ($temWhen) { " — so o 'When' foi ligado, que eh apenas o gate de modo" } else { "" }) + ". " +
            "CheckBox em coluna de Grid NAO alterna pelo binding nativo: o legado Fortyus suprime o toggle padrao " +
            "e alterna por codigo. Sem isso o CheckBox renderiza e recebe foco, mas clicar ou teclar Espaco/Enter " +
            "nao muda nada — e o sintoma parece bug de Enabled/Column.ReadOnly, que estao corretos. " +
            "REVISAR MANUAL: adicionar 4 handlers + BINDEVENT em TODO ponto que cria o controle (ConfigurarAba* E " +
            "o bloco defensivo IF !PEMSTATUS dos Carregar*). KeyPress: IF INLIST(par_nKeyCode,13,32) AND " +
            "INLIST(THIS.this_cModoAtual,'INCLUIR','ALTERAR') AND USED('<cursor>') AND !EOF('<cursor>') -> " +
            "REPLACE <cursor>.<campo> WITH IIF(<cursor>.<campo> = 0, 1, 0) + <grid>.Refresh() + NODEFAULT. " +
            "MouseUp: THIS.<Chk>KeyPress(13,0) + NODEFAULT. MouseDown e Click: NODEFAULT (suprimem o nativo, " +
            "evitam alternancia dupla). O gate de modo vai DENTRO do KeyPress: BINDEVENT descarta o retorno do " +
            "delegate, entao 'When' via BINDEVENT nao bloqueia edicao. PRE-REQUISITO: cursor READWRITE (Pattern " +
            "#184). Ref canonico Formsigredtv.prg:963-1585 e Formacg.prg pos-Erro146."
        Add-Correcao -Tipo "WARN-185-GRID-CHECKBOX-SEM-TOGGLE" -Linha $nLinha `
            -Original $Linhas[$nLinha - 1].Trim() `
            -Corrigido "(adicionar handlers Click/MouseDown/MouseUp/KeyPress com NODEFAULT + REPLACE no cursor)" `
            -Descricao $descricao
        Write-Host "[Pattern #185 WARN] Linha ${nLinha}: CheckBox '$chk' de grid sem handlers de toggle (faltam: $($faltando -join ', '))" -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-AddObjectBindEventIncoerente {
    # Pattern #186 (sweep #185, 2026-09-04): tres defeitos estruturais de
    # AddObject/BINDEVENT em colunas de Grid, todos detectaveis estaticamente
    # comparando os nomes por OBJETO-ALVO (grid + coluna):
    #
    # (A) WARN-186-ADDOBJECT-DUPLICADO — dois AddObject("<X>", ...) com o MESMO
    #     nome no MESMO alvo. VFP dispara "Object <X> is already defined" e o
    #     Init do form quebra. Achado em FormLin (grd_4c_Fases.Column4 com dois
    #     AddObject("Check1","CheckBox") identicos dentro do mesmo WITH).
    #
    # (B) WARN-186-CONTROLE-MORTO — controle adicionado numa coluna e NUNCA
    #     referenciado: o CurrentControl da coluna aponta para outro. Nao quebra,
    #     mas confunde quem le e engana o proximo detector. Achado em FormMda
    #     (check12 vs CurrentControl=check13) e Formpgr (Check1 vs check12).
    #
    # (C) WARN-186-BINDEVENT-MEMBRO-INEXISTENTE — BINDEVENT(<...>.ColumnN.<M>, ...)
    #     onde <M> nao eh membro nativo da Column (Text1/Header1) nem foi
    #     AddObject'd NAQUELA coluna. BINDEVENT com referencia invalida estoura no
    #     Init e o controle fica sem handler nenhum. Achado em FormMda: os 4
    #     BINDEVENT apontavam para grd_4c_Emps.Column1.Check1, controle que so
    #     existe em grd_4c_Opers.Column1 — o checkbox de Empresas ficou sem toggle.
    #
    # WARNING-only: (A) exigiria saber a extensao do bloco de configuracao do
    # objeto duplicado para remover; (B) e decisao de limpeza; (C) exige escolher
    # o membro correto entre os candidatos da coluna.
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    # GUARD RAPIDO
    $temAdd = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -like '*AddObject*' -and $Linhas[$i] -match '(?i)Column\d') { $temAdd = $true; break }
    }
    if (-not $temAdd) {
        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            if ($Linhas[$i] -match '(?i)BINDEVENT\s*\(\s*[\w.]*Column\d+\.\w+') { $temAdd = $true; break }
        }
    }
    if (-not $temAdd) { return $Linhas }

    $rxProc    = [regex]'(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+\w+'
    $rxEndProc = [regex]'(?i)^\s*(ENDPROC|ENDFUNC)\s*$'
    $rxWith    = [regex]'(?i)^\s*WITH\s+(.+?)\s*$'
    $rxEndWith = [regex]'(?i)^\s*ENDWITH\s*$'
    $rxVarAsg  = [regex]'(?i)^\s*(\w+)\s*=\s*([\w.]*\.[\w.]+)\s*$'
    $rxAdd     = [regex]'(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"(\w+)"\s*\)'
    $rxCurr    = [regex]'(?i)CurrentControl\s*=\s*"(\w+)"'
    $rxBind    = [regex]'(?i)BINDEVENT\s*\(\s*([\w.]+)\s*,\s*"(\w+)"'

    function Resolve-Alvo {
        param([string]$Expr, [hashtable]$VarMap)
        $d = 0
        while ($d -lt 6 -and -not [string]::IsNullOrWhiteSpace($Expr)) {
            $raiz = ($Expr -split '\.')[0]
            if ($raiz -match '(?i)^(THIS|THISFORM|_SCREEN)$') { break }
            if (-not $VarMap.ContainsKey($raiz.ToLower())) { break }
            $Expr = $VarMap[$raiz.ToLower()] + $Expr.Substring($raiz.Length)
            $d++
        }
        return $Expr
    }

    # Chave canonica do alvo: "<grid>|<coluna>". Devolve $null quando o nome do
    # grid NAO pode ser resolvido — sem isso colunas de grids diferentes caem na
    # mesma chave ("|1") e viram falso positivo de duplicata/controle morto.
    function Chave-Coluna {
        param([string]$Alvo)
        if ($Alvo -match '(?i)^(.*?)\.?Column(\d+)\s*$') {
            $g = $Matches[1].TrimEnd('.').Trim()
            $col = $Matches[2]
            # O ULTIMO segmento tem de SER o nome do grid. Casar "grd" como
            # substring aceitava parametros como `par_oGrd`, que representam grids
            # diferentes a cada chamada e colapsavam na mesma chave.
            $seg = ($g -split '\.')[-1]
            if ($seg -notmatch '(?i)^(grd|grade)\w*$') { return $null }
            return ($seg.ToLower() + "|" + $col)
        }
        return $null
    }

    $addPorAlvo  = @{}   # chave -> hashtable nome -> @(linhas INCONDICIONAIS)
    $currPorAlvo = @{}   # chave -> nome do CurrentControl
    $binds       = @()   # @{Chave; Membro; Linha}
    $varMap = @{}
    $pilha = New-Object System.Collections.ArrayList
    $depthIf = 0         # AddObject dentro de IF eh o re-add defensivo (Pattern #183)

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $ln = $Linhas[$i]
        if ($rxProc.IsMatch($ln) -or $rxEndProc.IsMatch($ln)) { $varMap = @{}; $pilha.Clear(); $depthIf = 0; continue }
        if ($ln -match '(?i)^\s*IF\s')          { $depthIf++ }
        elseif ($ln -match '(?i)^\s*ENDIF\s*$') { if ($depthIf -gt 0) { $depthIf-- } }
        $mv = $rxVarAsg.Match($ln)
        if ($mv.Success) { $varMap[$mv.Groups[1].Value.ToLower()] = $mv.Groups[2].Value; continue }
        $mw = $rxWith.Match($ln)
        if ($mw.Success) { [void]$pilha.Add($mw.Groups[1].Value); continue }
        if ($rxEndWith.IsMatch($ln)) { if ($pilha.Count -gt 0) { $pilha.RemoveAt($pilha.Count-1) }; continue }

        $prefixoDe = {
            param($linha, $idx)
            $pre = $linha.Substring(0, $idx).Trim()
            if ($pre -match '(?i)^(.+?)\.$') { return $Matches[1].Trim() }
            if (($pre -eq '.' -or $pre -eq '') -and $pilha.Count -gt 0) { return $pilha[$pilha.Count-1] }
            return $null
        }

        $ma = $rxAdd.Match($ln)
        if ($ma.Success) {
            $alvo = & $prefixoDe $ln $ma.Index
            if ($null -ne $alvo) {
                $k = Chave-Coluna (Resolve-Alvo -Expr $alvo -VarMap $varMap)
                # Só conta AddObject INCONDICIONAL: o re-add dentro de
                # IF !PEMSTATUS(...) dos Carregar* eh defensivo e legitimo
                # (Pattern #183) — conta-lo geraria falso positivo de duplicata.
                if ($null -ne $k -and $depthIf -eq 0) {
                    if (-not $addPorAlvo.ContainsKey($k)) { $addPorAlvo[$k] = @{} }
                    $n = $ma.Groups[1].Value.ToLower()
                    if (-not $addPorAlvo[$k].ContainsKey($n)) { $addPorAlvo[$k][$n] = @() }
                    $addPorAlvo[$k][$n] += ($i + 1)
                }
            }
            continue
        }

        $mc = $rxCurr.Match($ln)
        if ($mc.Success) {
            $alvo = & $prefixoDe $ln $mc.Index
            if ($null -ne $alvo) {
                $k = Chave-Coluna (Resolve-Alvo -Expr $alvo -VarMap $varMap)
                if ($null -ne $k) { $currPorAlvo[$k] = $mc.Groups[1].Value.ToLower() }
            }
            continue
        }

        foreach ($mb in $rxBind.Matches($ln)) {
            $ref = $mb.Groups[1].Value
            if ($ref -notmatch '(?i)^(.*Column\d+)\.(\w+)$') { continue }
            $k = Chave-Coluna (Resolve-Alvo -Expr $Matches[1] -VarMap $varMap)
            if ($null -ne $k) { $binds += @{ Chave = $k; Membro = $Matches[2].ToLower(); Linha = ($i + 1) } }
        }
    }

    # --- (A) AddObject duplicado no mesmo alvo ---
    foreach ($k in $addPorAlvo.Keys) {
        foreach ($nome in $addPorAlvo[$k].Keys) {
            $ls = $addPorAlvo[$k][$nome]
            if ($ls.Count -lt 2) { continue }
            $descricao = "Pattern #186-A: AddObject(`"$nome`") aparece $($ls.Count)x no MESMO alvo ($k) — linhas " +
                ($ls -join ", ") + ". VFP dispara `"Object $nome is already defined`" e o Init do form quebra. " +
                "REVISAR MANUAL: manter apenas o primeiro AddObject (com a configuracao do controle) e remover os " +
                "demais. Se as duas copias configuram propriedades diferentes, consolidar num bloco so. " +
                "Origem: sweep Pattern #185 (2026-09-04, FormLin grd_4c_Fases.Column4 com dois Check1 identicos)."
            Add-Correcao -Tipo "WARN-186-ADDOBJECT-DUPLICADO" -Linha $ls[1] `
                -Original $Linhas[$ls[1] - 1].Trim() `
                -Corrigido "(remover — objeto ja adicionado na linha $($ls[0]))" `
                -Descricao $descricao
            Write-Host "[Pattern #186-A] Linha $($ls[1]): AddObject('$nome') duplicado em $k (1o em $($ls[0]))" -ForegroundColor Red
        }
    }

    # --- (B) controle morto: adicionado mas nao eh o CurrentControl nem tem BINDEVENT ---
    foreach ($k in $addPorAlvo.Keys) {
        if (-not $currPorAlvo.ContainsKey($k)) { continue }
        if ($addPorAlvo[$k].Keys.Count -lt 2) { continue }
        $cc = $currPorAlvo[$k]
        foreach ($nome in $addPorAlvo[$k].Keys) {
            if ($nome -eq $cc) { continue }
            $temBind = $false
            foreach ($b in $binds) { if ($b.Chave -eq $k -and $b.Membro -eq $nome) { $temBind = $true; break } }
            if ($temBind) { continue }
            $l0 = $addPorAlvo[$k][$nome][0]
            $descricao = "Pattern #186-B: controle '$nome' foi adicionado em $k mas nunca eh usado — o " +
                "CurrentControl da coluna eh '$cc' e nao ha BINDEVENT apontando para '$nome'. Objeto morto: " +
                "ocupa memoria, confunde a leitura e engana os detectores que casam controle por nome. " +
                "REVISAR MANUAL: remover o AddObject e o bloco de configuracao de '$nome', ou — se a intencao era " +
                "que ELE fosse o controle da coluna — corrigir o CurrentControl. Origem: sweep Pattern #185 " +
                "(2026-09-04, FormMda check12 vs check13; Formpgr Check1 vs check12)."
            Add-Correcao -Tipo "WARN-186-CONTROLE-MORTO" -Linha $l0 `
                -Original $Linhas[$l0 - 1].Trim() `
                -Corrigido "(remover — CurrentControl da coluna eh '$cc')" `
                -Descricao $descricao
            Write-Host "[Pattern #186-B] Linha ${l0}: controle '$nome' morto em $k (CurrentControl = '$cc')" -ForegroundColor Yellow
        }
    }

    # --- (C) BINDEVENT em membro que nao existe naquela coluna ---
    $nativos = @{ 'text1' = $true; 'header1' = $true }
    foreach ($b in $binds) {
        if ($nativos.ContainsKey($b.Membro)) { continue }
        if ($addPorAlvo.ContainsKey($b.Chave) -and $addPorAlvo[$b.Chave].ContainsKey($b.Membro)) { continue }
        # so avisa se a coluna tem ALGUM AddObject (senao pode ser coluna de outro
        # grid que o resolvedor nao alcancou — evita falso positivo)
        if (-not $addPorAlvo.ContainsKey($b.Chave)) { continue }
        $cands = ($addPorAlvo[$b.Chave].Keys | Sort-Object) -join ", "
        $cc = if ($currPorAlvo.ContainsKey($b.Chave)) { $currPorAlvo[$b.Chave] } else { "(nenhum)" }
        $descricao = "Pattern #186-C: BINDEVENT aponta para '$($b.Membro)' em $($b.Chave), membro que NAO existe " +
            "nessa coluna. Controles realmente adicionados ali: $cands (CurrentControl = '$cc'). BINDEVENT com " +
            "referencia de objeto invalida estoura no Init do form, e o controle que deveria ser ligado fica sem " +
            "handler nenhum. Causa tipica: copiar o bloco de BINDEVENT de outro grid sem trocar o nome do controle. " +
            "REVISAR MANUAL: repontar para o CurrentControl da coluna ('$cc'). Origem: sweep Pattern #185 " +
            "(2026-09-04, FormMda — os 4 BINDEVENT de grd_4c_Emps.Column1 apontavam para Check1, que so existe em " +
            "grd_4c_Opers.Column1; o checkbox de Empresas ficou sem toggle)."
        Add-Correcao -Tipo "WARN-186-BINDEVENT-MEMBRO-INEXISTENTE" -Linha $b.Linha `
            -Original $Linhas[$b.Linha - 1].Trim() `
            -Corrigido "(repontar para '$cc' — controles existentes: $cands)" `
            -Descricao $descricao
        Write-Host "[Pattern #186-C] Linha $($b.Linha): BINDEVENT em '$($b.Membro)' inexistente em $($b.Chave) (ha: $cands)" -ForegroundColor Red
    }

    return $Linhas
}

function Corrigir-IIFCheckBoxValueNumerico {
    # Pattern #187 (Erro147, 2026-09-08): IIF() com CheckBox.Value como condicao.
    #
    # CheckBox.Value eh NUMERICO (0/1) nos forms gerados (`.Value = 0` no bloco
    # WITH do AddObject). IIF() exige LOGICO no 1o argumento: passar numero
    # dispara VFP9 erro 11 "Function argument value, type, or count is invalid."
    # Pior: em FormParaBO o erro cai no CATCH e o metodo aborta no meio — o
    # restante das propriedades do BO nunca eh preenchido e o Salvar segue,
    # gravando um registro parcial (bug silencioso, pior que a caixa de erro).
    #
    # Fix: comparar explicitamente -> IIF(chk_4c_X.Value = 1, 1, 0).
    #
    # Guard de tipo: so muta se o controle for CheckBox (AddObject "CheckBox" ou
    # prefixo canonico chk_4c_) E a inicializacao do WITH for numerica
    # (.Value = 0 / .Value = 1). Se for logica (.Value = .F.), comparar com 1
    # daria "Operator/operand type mismatch" — nesse caso emite
    # WARN-187-CHECKBOX-VALUE-LOGICO em vez de mutar.
    # Idempotente: a regex exige virgula imediatamente apos .Value.
    # Origem: Erro147 (2026-09-08, Formcfo — "Erro em FormParaBO: Function
    # argument value, type, or count is invalid." ao salvar CFOP).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # GUARD RAPIDO: precisa existir IIF( ... .Value ,
    $temIIF = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)IIF\s*\(\s*[\w.]*\.Value\s*,') { $temIIF = $true; break }
    }
    if (-not $temIIF) { return $Linhas }

    # Mapa: nome do controle -> tipo do AddObject / literal do .Value inicial
    $tipoCtrl   = @{}
    $valorCtrl  = @{}
    $rxAdd      = [regex]'(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"(\w+)"\s*\)'
    $rxWithCtrl = [regex]'(?i)^\s*WITH\s+.*?\.(\w+)\s*$'
    $rxValor    = [regex]'(?i)^\s*\.Value\s*=\s*(.+?)\s*$'
    $atual = ""
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mA = $rxAdd.Match($Linhas[$i])
        if ($mA.Success) { $tipoCtrl[$mA.Groups[1].Value.ToLower()] = $mA.Groups[2].Value }
        $mW = $rxWithCtrl.Match($Linhas[$i])
        if ($mW.Success) { $atual = $mW.Groups[1].Value.ToLower(); continue }
        if ($Linhas[$i] -imatch '^\s*ENDWITH\s*$') { $atual = ""; continue }
        if ($atual -ne "") {
            $mV = $rxValor.Match($Linhas[$i])
            if ($mV.Success -and -not $valorCtrl.ContainsKey($atual)) {
                $valorCtrl[$atual] = $mV.Groups[1].Value
            }
        }
    }

    # Uso: IIF( <caminho>.<controle>.Value ,
    $rxUso = [regex]'(?i)(IIF\s*\(\s*)((?:[\w]+\.)*(\w+)\.Value)(\s*,)'

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '^\s*\*') { continue }   # comentario
        if ($Linhas[$i] -notmatch '(?i)IIF\s*\(\s*[\w.]*\.Value\s*,') { continue }

        $linhaOrig = $Linhas[$i]
        $nova      = $linhaOrig
        $mutou     = $false

        foreach ($m in $rxUso.Matches($linhaOrig)) {
            $ctrl = $m.Groups[3].Value.ToLower()
            $tipo = if ($tipoCtrl.ContainsKey($ctrl)) { $tipoCtrl[$ctrl] } else { "" }

            # So trata CheckBox (declarado como tal ou com prefixo canonico chk_4c_)
            $ehCheck = ($tipo -ieq "CheckBox") -or ($ctrl -like 'chk_4c_*')
            if (-not $ehCheck) { continue }

            $ini = if ($valorCtrl.ContainsKey($ctrl)) { $valorCtrl[$ctrl] } else { "" }
            if ($ini -match '(?i)^\.[TF]\.$') {
                # CheckBox com Value LOGICO: comparar com 1 quebraria. So avisa.
                Add-Correcao -Tipo "WARN-187-CHECKBOX-VALUE-LOGICO" -Linha ($i + 1) `
                    -Original $linhaOrig.TrimEnd() -Corrigido "(REVISAR MANUAL)" `
                    -Descricao ("Pattern #187: IIF() usa " + $m.Groups[2].Value + " como condicao, mas o controle foi " +
                        "inicializado com Value LOGICO (" + $ini + "). IIF exige logico, entao a linha pode estar correta; " +
                        "se o CheckBox alimenta coluna NUMERICA, padronizar para .Value = 0 e comparar com = 1. " +
                        "Origem: Erro147 (2026-09-08 Formcfo).")
                Write-Host "[Pattern #187] Linha $($i + 1): CheckBox '$ctrl' com Value logico - revisar manual" -ForegroundColor Yellow
                continue
            }

            $velho      = $m.Groups[1].Value + $m.Groups[2].Value + $m.Groups[4].Value
            $novoTrecho = $m.Groups[1].Value + $m.Groups[2].Value + " = 1" + $m.Groups[4].Value
            $nova       = $nova.Replace($velho, $novoTrecho)
            $mutou      = $true
        }

        if ($mutou) {
            Add-Correcao -Tipo "AUTO-187-IIF-CHECKBOX-VALUE-NUMERICO" -Linha ($i + 1) `
                -Original $linhaOrig.TrimEnd() -Corrigido $nova.TrimEnd() `
                -Descricao ("Pattern #187: IIF(<CheckBox>.Value, ...) dispara VFP9 erro 11 'Function argument value, " +
                    "type, or count is invalid.' porque CheckBox.Value eh NUMERICO (0/1) e IIF exige condicao LOGICA. " +
                    "Em FormParaBO o erro cai no CATCH e aborta o metodo no meio - o Salvar segue e grava registro " +
                    "parcial. Fix: comparar explicitamente com = 1. Origem: Erro147 (2026-09-08 Formcfo).")
            $Linhas[$i] = $nova
            Write-Host "[Pattern #187] Linha $($i + 1): IIF(chk.Value, ...) -> IIF(chk.Value = 1, ...)" -ForegroundColor Green
        }
    }

    return $Linhas
}

function Corrigir-ControlSourceNumericoIndice1Based {
    # Pattern #188 (Erro147, 2026-09-08) - WARNING-only, 3 eixos.
    #
    # No SCX legado, ComboBox/OptionGroup com ControlSource = "cr<X>.<coluna
    # NUMERICA>" grava o INDICE do item selecionado (1 = 1o item, 2 = 2o item,
    # 0 = nada selecionado), NUNCA um booleano 0/1. A migracao costuma inverter
    # isso de tres formas, todas silenciosas (gravam valor errado no banco):
    #
    # (A) WARN-188-ROWSOURCE-PLACEHOLDER - .RowSource = "0,1" (ou "0,1,2,...")
    #     num ComboBox: lista inventada pelo gerador no lugar da lista real do
    #     SCX (Sim,Nao / Nao,Base,Preco / ...). Alem de quebrar a UX (PILAR 1),
    #     denuncia que o mapeamento foi feito por valor e nao por indice.
    #
    # (B) WARN-188-COMBO-CHAR-EM-COLUNA-NUMERICA - BO.this_n<X> = ALLTRIM(<cbo>.Value)
    #     grava o texto do combo em propriedade/coluna numerica.
    #     Correto: BO.this_n<X> = <cbo>.ListIndex
    #
    # (C) WARN-188-COMBO-VALUE-STR-NUMERICO - <cbo>.Value = LTRIM(STR(BO.this_n<X>...))
    #     exibe a coluna numerica como texto do item.
    #     Correto: <cbo>.ListIndex = IIF(BETWEEN(val, 1, N), val, 0)
    #
    # WARNING-only: a correcao exige o RowSource REAL do SCX legado (quantos
    # itens e em que ordem) e a distribuicao da coluna no banco - regex nao tem
    # como inventar. OptionGroup segue a mesma regra (grava opt.Value cru; o
    # inverso, opt.Value = IIF(BETWEEN(val,1,N), val, 0)).
    # Origem: Erro147 (2026-09-08, Formcfo - 7 combos e 12 OptionGroups gravavam
    # 0/1 em vez do indice; situas gravava 0=Ativo enquanto o proprio grid do
    # form pintava situas=1 como Ativo, seguindo o legado).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    $rxWithCtrl  = [regex]'(?i)^\s*WITH\s+.*?\.(\w+)\s*$'
    $rxAdd       = [regex]'(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"(\w+)"\s*\)'
    $rxRowSource = [regex]'(?i)^\s*\.RowSource\s*=\s*"((?:\d\s*,\s*)+\d)"\s*$'
    $rxCharEmNum = [regex]'(?i)\.(this_n\w+)\s*=\s*ALLTRIM\s*\(\s*[\w.]*\b(cbo_4c_\w+)\.Value\s*\)'
    $rxValueStr  = [regex]'(?i)\b(cbo_4c_\w+)\.Value\s*=\s*(?:LTRIM|ALLTRIM)?\s*\(?\s*STR\s*\(\s*[\w.]*\.(this_n\w+)'

    # Mapa controle -> tipo (eixo A so avisa em ComboBox)
    $tipoCtrl = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mA = $rxAdd.Match($Linhas[$i])
        if ($mA.Success) { $tipoCtrl[$mA.Groups[1].Value.ToLower()] = $mA.Groups[2].Value }
    }

    $atual = ""
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*\*') { continue }

        $mW = $rxWithCtrl.Match($linha)
        if ($mW.Success) { $atual = $mW.Groups[1].Value.ToLower(); continue }
        if ($linha -imatch '^\s*ENDWITH\s*$') { $atual = ""; continue }

        # (A) RowSource placeholder numerico
        $mR = $rxRowSource.Match($linha)
        if ($mR.Success) {
            $tipo = if ($atual -ne "" -and $tipoCtrl.ContainsKey($atual)) { $tipoCtrl[$atual] } else { "" }
            if ($tipo -ieq "ComboBox" -or $atual -like 'cbo_4c_*') {
                Add-Correcao -Tipo "WARN-188-ROWSOURCE-PLACEHOLDER" -Linha ($i + 1) `
                    -Original $linha.TrimEnd() -Corrigido "(REVISAR MANUAL)" `
                    -Descricao ("Pattern #188-A: RowSource de digitos (" + $mR.Groups[1].Value + ") em '" + $atual +
                        "' eh placeholder do gerador. Copiar a lista EXATA do SCX legado. Se o controle era ligado a " +
                        "coluna NUMERICA (ControlSource no SCX), o valor gravado eh o ListIndex (1=1o item, 2=2o item, " +
                        "0=nada selecionado) - usar BO.this_nX = <cbo>.ListIndex e o inverso " +
                        "<cbo>.ListIndex = IIF(BETWEEN(val,1,N),val,0). ComboBox com ColumnCount=2 + BoundColumn=2 grava a " +
                        "2a coluna do RowSource. Origem: Erro147 (2026-09-08 Formcfo).")
                Write-Host "[Pattern #188-A] Linha $($i + 1): RowSource placeholder em '$atual'" -ForegroundColor Yellow
            }
        }

        # (B) grava texto do combo em propriedade numerica
        foreach ($m in $rxCharEmNum.Matches($linha)) {
            Add-Correcao -Tipo "WARN-188-COMBO-CHAR-EM-COLUNA-NUMERICA" -Linha ($i + 1) `
                -Original $linha.TrimEnd() -Corrigido "(REVISAR MANUAL)" `
                -Descricao ("Pattern #188-B: " + $m.Groups[1].Value + " eh propriedade NUMERICA mas recebe ALLTRIM(" +
                    $m.Groups[2].Value + ".Value) (texto do combo). No legado, ComboBox com ControlSource numerico grava o " +
                    "INDICE do item. Trocar por BO." + $m.Groups[1].Value + " = " + $m.Groups[2].Value + ".ListIndex. " +
                    "Conferir a distribuicao real da coluna no banco antes de assumir 0/1. Origem: Erro147 (2026-09-08 Formcfo).")
            Write-Host "[Pattern #188-B] Linha $($i + 1): $($m.Groups[1].Value) = ALLTRIM($($m.Groups[2].Value).Value)" -ForegroundColor Yellow
        }

        # (C) le coluna numerica como texto do item
        foreach ($m in $rxValueStr.Matches($linha)) {
            Add-Correcao -Tipo "WARN-188-COMBO-VALUE-STR-NUMERICO" -Linha ($i + 1) `
                -Original $linha.TrimEnd() -Corrigido "(REVISAR MANUAL)" `
                -Descricao ("Pattern #188-C: " + $m.Groups[1].Value + ".Value = STR(" + $m.Groups[2].Value + ") exibe a " +
                    "coluna numerica como texto do item - so funciona com RowSource placeholder de digitos. Trocar por " +
                    $m.Groups[1].Value + ".ListIndex = IIF(BETWEEN(BO." + $m.Groups[2].Value + ", 1, N), BO." +
                    $m.Groups[2].Value + ", 0), com N = numero de itens do RowSource do SCX. " +
                    "Origem: Erro147 (2026-09-08 Formcfo).")
            Write-Host "[Pattern #188-C] Linha $($i + 1): $($m.Groups[1].Value).Value = STR($($m.Groups[2].Value))" -ForegroundColor Yellow
        }
    }

    return $Linhas
}


function Corrigir-SucessoSemGravarEListaDistinct {
    # Pattern #189 (Erro148, 2026-09-08) - WARNING-only, 2 eixos.
    #
    # (A) WARN-189-SUCESSO-SEM-GRAVAR - metodo de gravacao que percorre um cursor
    #     de detalhe (grade de itens/ocorrencias/parcelas) marca sucesso quando o
    #     cursor esta VAZIO:
    #         IF !USED(par_cCursorOco) OR RECCOUNT(par_cCursorOco) = 0
    #             loc_lSucesso = .T.       && <-- nada foi gravado
    #     O form entao exibe MsgInfo("... salvos com sucesso!") e volta para a
    #     lista sem que exista registro nenhum. Em INCLUSAO isso tem de ser
    #     bloqueado ANTES (contar linhas com a coluna-chave preenchida e avisar);
    #     em ALTERAR a lista vazia pode ser legitima quando o legado apaga e
    #     reinsere (significa remover todos os itens) — por isso WARNING, nao
    #     auto-mutate: o corretor nao sabe qual modo chamou o metodo.
    #
    # (B) WARN-189-LISTA-SELECT-DISTINCT - `SELECT DISTINCT` no metodo Buscar()
    #     de BO CRUD. A lista do legado normalmente vem de `Select * From <tab>`
    #     (uma linha por registro); trocar por DISTINCT de um subconjunto esconde
    #     colunas E tira a PK do cursor, o que muda a semantica de Alterar/Excluir
    #     (a linha selecionada deixa de ter chave e o Excluir vira exclusao em
    #     massa por chave secundaria). Ha casos legitimos de DISTINCT, dai o
    #     WARNING.
    #
    # Origem: Erro148 (2026-09-08, FormSIGPRLNC "Cadastro de Lancamentos" — user
    # reportou "clicando em incluir e inserindo o grupo e conta e clicar em gravar
    # nao grava o registro"; a lista ainda mostrava os captions da grade de
    # detalhe por causa do DISTINCT + colunas copiadas da Page2).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    $nomeArq = Split-Path -Leaf $Arquivo

    # ---------------- (A) sucesso com cursor vazio ----------------
    # Casa a guarda de "cursor ausente/vazio" e procura, nas 3 linhas seguintes,
    # a atribuicao de sucesso (.T.) sem nenhuma escrita no banco no meio.
    $rxGuardaVazio = [regex]'(?i)^\s*IF\s+.*(!|NOT\s+)USED\s*\(\s*([\w."]+)\s*\).*(RECCOUNT\s*\(|EOF\s*\()'
    $rxVazioSimples = [regex]'(?i)^\s*IF\s+.*RECCOUNT\s*\(\s*([\w."]+)\s*\)\s*(=|==)\s*0'
    # So flags de SUCESSO. NAO casar loc_lAbortar/loc_lErro/loc_lSair etc: `.T.`
    # neles significa "abortar", nao "gravou" (falso positivo pego no teste do
    # proprio SIGPRLNCBO corrigido, onde a linha seguinte eh loc_lAbortar = .T.).
    $rxSucesso     = [regex]'(?i)^\s*(loc_l(Sucesso|Ok|Retorno|Gravou|Salvou|Gravado|Salvo)\w*|llSucesso|llOk)\s*=\s*\.T\.\s*$'

    for ($i = 0; $i -lt $Linhas.Count - 1; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*\*') { continue }
        if (-not ($rxGuardaVazio.IsMatch($linha) -or $rxVazioSimples.IsMatch($linha))) { continue }

        $fim = [Math]::Min($i + 3, $Linhas.Count - 1)
        for ($j = $i + 1; $j -le $fim; $j++) {
            if ($Linhas[$j] -match '^\s*\*') { continue }
            # se houver INSERT/UPDATE/DELETE/SQLEXEC no meio, nao eh o caso
            if ($Linhas[$j] -match '(?i)(SQLEXEC|INSERT\s+INTO|UPDATE\s+\w|DELETE\s+FROM)') { break }
            if ($rxSucesso.IsMatch($Linhas[$j])) {
                Add-Correcao -Tipo "WARN-189-SUCESSO-SEM-GRAVAR" -Linha ($j + 1) `
                    -Original $Linhas[$j].TrimEnd() -Corrigido "(REVISAR MANUAL)" `
                    -Descricao ("Pattern #189-A: o metodo marca sucesso (.T.) no ramo em que o cursor de detalhe esta " +
                        "VAZIO (guarda na linha " + ($i + 1) + ") — nada eh gravado e mesmo assim o form costuma exibir " +
                        "MsgInfo de sucesso e voltar para a lista. Em modo de INCLUSAO, bloquear ANTES de chamar o BO: " +
                        "contar as linhas do cursor com a coluna-chave preenchida e, se zero, MsgAviso(Informe ao menos " +
                        "um item antes de gravar) + RETURN. Em ALTERAR a lista vazia pode ser legitima (apaga-e-reinsere " +
                        "= remover todos os itens), por isso nao ha auto-fix. Origem: Erro148 (2026-09-08 FormSIGPRLNC).")
                Write-Host "[Pattern #189-A] Linha $($j + 1): sucesso .T. com cursor de detalhe vazio" -ForegroundColor Yellow
                break
            }
        }
    }

    # ---------------- (B) SELECT DISTINCT na lista do CRUD ----------------
    if ($nomeArq -like '*BO.prg') {
        $dentroBuscar = $false
        $rxProcBuscar = [regex]'(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+Buscar\b'
        $rxProcQualquer = [regex]'(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+\w+'
        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            $linha = $Linhas[$i]
            if ($rxProcBuscar.IsMatch($linha)) { $dentroBuscar = $true; continue }
            if ($dentroBuscar -and $rxProcQualquer.IsMatch($linha)) { $dentroBuscar = $false }
            if (-not $dentroBuscar) { continue }
            if ($linha -match '^\s*\*') { continue }

            if ($linha -match '(?i)SELECT\s+DISTINCT') {
                Add-Correcao -Tipo "WARN-189-LISTA-SELECT-DISTINCT" -Linha ($i + 1) `
                    -Original $linha.TrimEnd() -Corrigido "(REVISAR MANUAL)" `
                    -Descricao ("Pattern #189-B: Buscar() do BO monta a lista do CRUD com SELECT DISTINCT. No legado a " +
                        "lista costuma vir de Select * From <tabela> (UMA linha por registro) com as colunas do " +
                        ".pfSqlTabela(1).pColuna(...) do Init. DISTINCT de um subconjunto esconde colunas e tira a PK do " +
                        "cursor — sem a PK, Alterar/Excluir passam a operar por chave secundaria e o Excluir vira " +
                        "exclusao em massa (apaga linhas que o usuario nao selecionou). Conferir o Init do SCX legado; " +
                        "se o DISTINCT for mesmo necessario, garantir que o Excluir use a chave certa. " +
                        "Origem: Erro148 (2026-09-08 FormSIGPRLNC).")
                Write-Host "[Pattern #189-B] Linha $($i + 1): SELECT DISTINCT em Buscar() de BO CRUD" -ForegroundColor Yellow
            }
        }
    }

    return $Linhas
}

function Corrigir-PaginaDadosSemCabecalho {
    # Pattern #190 (Erro152, 2026-09-08) - WARNING-only.
    #
    # Form CRUD cuja pagina DADOS nao tem a faixa cinza do cabecalho que a
    # pagina Lista tem. O padrao adotado no sistema novo eh a faixa nas DUAS
    # paginas (decisao do time; o frmcadastro legado so tem cntSombra na Lista).
    #
    # Bloco canonico: Formcfo.prg ConfigurarPaginaDados - cnt_4c_Cabecalho
    # (Top=29, Height=80, BackColor RGB(100,100,100)) com lbl_4c_Sombra (preto,
    # Top=15) e lbl_4c_Titulo (branco, Top=18), Tahoma 16 bold, Caption =
    # THIS.Caption. Tem de ser o PRIMEIRO AddObject da pagina para os
    # containers de botao (Top=29..33) desenharem POR CIMA da faixa.
    #
    # A deteccao NAO usa o nome do container: 8 forms chamam a mesma faixa de
    # `cnt_4c_Sombra` (nome do legado) em vez de `cnt_4c_Cabecalho`, e procurar
    # pelo nome fez o sweep injetar faixa DUPLICADA em FormFte/FormUfs/Formpgr.
    # Aqui o cabecalho eh reconhecido pelo par BackColor=RGB(100,100,100) +
    # Height >= 60 num Container criado direto na pagina.
    #
    # WARNING-only: injetar exige checar se algum controle de dados ficaria sob
    # a faixa (Top < 109). Quando fica, o conteudo precisa ser deslocado para
    # baixo - e em 29 forms do sweep isso estouraria o rodape, exigindo
    # redesenho. Ferramentas: automation\DiagnosticoCabecalhoPaginas.ps1 (ve o
    # estado) e automation\InjetarCabecalhoPaginaDados.ps1 (injeta onde cabe).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    # so forms CRUD: precisam ter Page2 (pagina de dados)
    $temPage2 = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)THIS\.pgf_4c_Paginas\.Page2') { $temPage2 = $true; break }
    }
    if (-not $temPage2) { return $Linhas }

    # mapeia containers -> pagina e marca os que sao faixa de cabecalho
    $varPag = @{}; $pagDe = @{}; $ehCab = @{}; $linhaDe = @{}
    $obj = ''; $altura = 0; $cor = $false
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -match '(?i)^\s*(\w+)\s*=\s*THIS\.pgf_4c_Paginas\.Page(\d)') { $varPag[$Matches[1]] = [int]$Matches[2]; continue }

        $novo = ''; $pagina = -1
        if ($l -match '(?i)THIS\.pgf_4c_Paginas\.Page(\d)\.AddObject\s*\(\s*"(\w+)"\s*,\s*"Container"') {
            $pagina = [int]$Matches[1]; $novo = $Matches[2]
        }
        elseif ($l -match '(?i)(\w+)\.AddObject\s*\(\s*"(\w+)"\s*,\s*"Container"\s*\)') {
            $pai = $Matches[1]; $novo = $Matches[2]
            if ($varPag.ContainsKey($pai)) { $pagina = $varPag[$pai] } else { $pagina = 0 }
        }
        if ($novo -ne '') {
            if ($obj -ne '' -and $cor -and $altura -ge 60) { $ehCab[$obj] = $true }
            $obj = $novo; $pagDe[$obj] = $pagina; $linhaDe[$obj] = $i + 1; $altura = 0; $cor = $false
            continue
        }
        if ($obj -ne '') {
            if ($l -match '(?i)^\s*\.BackColor\s*=\s*RGB\(\s*100\s*,\s*100\s*,\s*100\s*\)') { $cor = $true }
            if ($l -match '(?i)^\s*\.Height\s*=\s*(\d+)' -and $altura -eq 0) { $altura = [int]$Matches[1] }
        }
    }
    if ($obj -ne '' -and $cor -and $altura -ge 60) { $ehCab[$obj] = $true }

    $ignoraNome = '(?i)(Botoes|Salva|Saida|Botao|Cmd)'
    $cabP1 = @($ehCab.Keys | Where-Object { $pagDe[$_] -eq 1 -and $_ -notmatch $ignoraNome })
    $cabP2 = @($ehCab.Keys | Where-Object { $pagDe[$_] -eq 2 -and $_ -notmatch $ignoraNome })

    if ($cabP2.Count -ge 1) { return $Linhas }          # ja tem faixa na Dados
    if ($cabP1.Count -eq 0) { return $Linhas }          # form sem faixa em pagina nenhuma: outro caso

    Add-Correcao -Tipo "WARN-190-PAGINA-DADOS-SEM-CABECALHO" -Linha $linhaDe[$cabP1[0]] `
        -Original ("pagina Lista tem '" + $cabP1[0] + "', pagina Dados nao tem faixa") `
        -Corrigido "(REVISAR MANUAL)" `
        -Descricao ("Pattern #190: a pagina DADOS nao tem a faixa cinza do cabecalho que a Lista tem. " +
            "Padrao do sistema novo: faixa nas DUAS paginas (decisao do time no Erro152; o frmcadastro legado " +
            "so tem cntSombra na Lista). Copiar o bloco canonico de Formcfo.prg ConfigurarPaginaDados " +
            "(cnt_4c_Cabecalho Top=29 Height=80 BackColor RGB(100,100,100) + lbl_4c_Sombra preto Top=15 + " +
            "lbl_4c_Titulo branco Top=18, Tahoma 16 bold, Caption=THIS.Caption) como PRIMEIRO AddObject da " +
            "pagina, para os containers de botao desenharem por cima. ANTES de injetar, conferir se algum " +
            "controle de dados fica com Top < 109: se ficar, o conteudo precisa ser deslocado para baixo, e " +
            "se o deslocamento estourar o rodape o form precisa de redesenho. Ferramentas: " +
            "automation\DiagnosticoCabecalhoPaginas.ps1 e automation\InjetarCabecalhoPaginaDados.ps1. " +
            "Origem: Erro152 (2026-09-08).")
    Write-Host "[Pattern #190] pagina Dados sem a faixa do cabecalho (Lista tem '$($cabP1[0])')" -ForegroundColor Yellow

    return $Linhas
}
function Corrigir-LabelForeColorBrancoInvisivel {
    # Pattern #191 (Erro153, 2026-09-09) - WARNING-only.
    #
    # Label/CheckBox/OptionButton de DADOS com .ForeColor = RGB(255,255,255)
    # criado direto numa Page do PageFrame (ou em container transparente/claro).
    # As Pages recebem .Picture = fundo_cad_1003.jpg (textura CLARA) POR CIMA do
    # .BackColor = RGB(100,100,100), entao o texto branco fica invisivel: o
    # usuario clica Incluir, cai na aba Dados e ve as caixas sem legenda.
    #
    # Canonico quando o SCX legado nao declara ForeColor (classe `say` do
    # Framework): RGB(90, 90, 90). Quando declara, copiar o valor EXATO
    # (36,84,155 nos titulos de secao; 255,0,0 nas notas de rodape). Por isso o
    # pattern eh WARNING-only: a cor certa vem do dump do legado, e trocar tudo
    # por 90,90,90 achataria as cores de secao (violaria o PILAR 1).
    #
    # NAO acusa (branco legitimo):
    #   - lbl_4c_Titulo / lbl_4c_LblTitulo / lbl_4c_Sombra da faixa do cabecalho;
    #   - controle dentro de container OPACO escuro (BackStyle=1 + BackColor
    #     RGB(100,100,100)/RGB(90,90,90)), e o proprio controle quando ele mesmo
    #     declara esse par;
    #   - HighlightForeColor / SelectedForeColor / SelectedItemForeColor, que sao
    #     o texto da linha selecionada sobre realce escuro (por isso o regex
    #     ancora em ^\s*\.ForeColor).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notlike 'Form*.prg') { return $Linhas }

    # 1) aliases de variavel: loc_oX = <expr>  ->  ultimo segmento de <expr>
    $alias = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*((?:loc_|par_)\w+)\s*=\s*([A-Za-z_][\w\.\(\)]*)\s*$') {
            $partes = $Matches[2] -split '\.'
            $alias[$Matches[1]] = $partes[$partes.Count - 1]
        }
    }

    # 2) BackStyle/BackColor de cada objeto criado por AddObject
    $bs = @{}; $bc = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)AddObject\s*\(\s*"(\w+)"') {
            $ob = $Matches[1]
            for ($j = $i + 1; $j -lt [Math]::Min($i + 31, $Linhas.Count); $j++) {
                if ($Linhas[$j] -match '(?i)AddObject\s*\(') { break }
                if ($Linhas[$j] -match '(?i)^\s*\.BackStyle\s*=\s*(\d+)')  { $bs[$ob] = [int]$Matches[1] }
                if ($Linhas[$j] -match '(?i)^\s*\.BackColor\s*=\s*RGB\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*\)') {
                    $bc[$ob] = [int]$Matches[1] + [int]$Matches[2] + [int]$Matches[3]
                }
            }
        }
    }

    $isPagina = '(?i)^(loc_oPg\d?|loc_oPagina\d?|par_oPagina\d?|loc_oPage\d?|par_oPage\d?|Page\d|Pages|THIS|)$'
    $ignoraNome = '(?i)^lbl_4c_(Titulo|LblTitulo|Sombra|titulo\d)$'

    $achados = @()
    $cur = ''; $pai = ''
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]

        if ($l -match '(?i)^\s*WITH\s+([\w\.\(\)"\+ ]+?)\s*$') {
            $partes = ($Matches[1] -replace '\s', '') -split '\.'
            $cur = $partes[$partes.Count - 1]
            $pai = if ($partes.Count -gt 1) { $partes[$partes.Count - 2] } else { '' }
            continue
        }

        # .ForeColor = RGB(255,255,255) ou .Buttons(N).ForeColor = RGB(255,255,255)
        if ($l -notmatch '(?i)^\s*\.(Buttons\(\d+\)\.)?ForeColor\s*=\s*RGB\(\s*255\s*,\s*255\s*,\s*255\s*\)\s*$') { continue }
        if ($cur -match $ignoraNome) { continue }

        # rotulo de barra de progresso (lbl_4c_Porcento sobre shp_4c_Barra):
        # o legado tambem usa branco - a legenda so aparece quando a barra enche.
        if ($cur -match '(?i)Porcento|Percent' -and $pai -match '(?i)Barra') { continue }

        # o proprio controle eh um bloco opaco escuro? (ex.: lbl_4c_TxtCaption)
        if ($bs.ContainsKey($cur) -and $bs[$cur] -eq 1 -and $bc.ContainsKey($cur) -and $bc[$cur] -lt 400) { continue }

        $alvo = $pai
        if ($alias.ContainsKey($alvo)) { $alvo = $alias[$alvo] }
        if ($alvo -notmatch $isPagina) {
            # container: branco so eh legitimo se ele for OPACO e ESCURO
            $opaco  = ($bs.ContainsKey($alvo) -and $bs[$alvo] -eq 1) -or (-not $bs.ContainsKey($alvo) -and $bc.ContainsKey($alvo))
            $escuro = $bc.ContainsKey($alvo) -and $bc[$alvo] -lt 400
            if ($opaco -and $escuro) { continue }
        }

        $achados += [PSCustomObject]@{ Linha = $i + 1; Obj = $cur; Pai = $alvo }
    }

    if ($achados.Count -eq 0) { return $Linhas }

    $amostra = ($achados | Select-Object -First 6 | ForEach-Object { "$($_.Obj)@$($_.Linha)" }) -join ', '
    Add-Correcao -Tipo "WARN-191-FORECOLOR-BRANCO-INVISIVEL" -Linha $achados[0].Linha `
        -Original ("$($achados.Count) controle(s) com .ForeColor = RGB(255,255,255): " + $amostra) `
        -Corrigido "(REVISAR MANUAL - canonico RGB(90, 90, 90))" `
        -Descricao ("Pattern #191: label/checkbox/optionbutton de DADOS com ForeColor branco criado direto na " +
            "Page (ou em container transparente/claro). As Pages recebem .Picture = fundo_cad_1003.jpg (textura " +
            "CLARA) POR CIMA do .BackColor = RGB(100,100,100), entao o texto branco fica INVISIVEL - o usuario " +
            "clica Incluir, cai na aba Dados e ve as caixas de texto sem legenda. Cor certa: se o objeto do SCX " +
            "legado NAO declara ForeColor (classe `say` do Framework), usar RGB(90, 90, 90); se declara, copiar o " +
            "valor EXATO (36,84,155 nos titulos de secao em Verdana, 255,0,0 nas notas de rodape). Ao procurar o " +
            "objeto no dump do legado, conferir os DOIS nomes: Say<N> do legado costuma virar lbl_4c_Label<N> no " +
            "migrado. Branco continua correto em lbl_4c_Titulo/lbl_4c_Sombra do cabecalho, em label dentro de " +
            "container opaco escuro (BackStyle=1 + BackColor RGB(100,100,100)/RGB(90,90,90)) e nas propriedades " +
            "HighlightForeColor/SelectedForeColor/SelectedItemForeColor. Origem: Erro153 (2026-09-09, FormARV; " +
            "sweep de 217 sites em 23 forms).")
    Write-Host "[Pattern #191] $($achados.Count) ForeColor branco invisivel: $amostra" -ForegroundColor Yellow

    return $Linhas
}

function Get-HelpersUtils {
    # Lista barata dos helpers globais de projeto\app\utils\*.prg (3 arquivos).
    # Usada como PRE-FILTRO do Pattern #192: Msg*/Formatar*/Escapar*/Tratar*/
    # Converter* sao chamados "nus" em praticamente todo arquivo do projeto e
    # sao legitimos; descarta-los aqui evita montar o catalogo completo
    # (varredura de ~875 .prg, ~5s) nos 831 arquivos do sweep.
    if ($null -ne $script:HelpersUtils) { return $script:HelpersUtils }

    $h = @{}
    $dir = Join-Path (Get-RaizRepo4c) "projeto\app\utils"
    if (Test-Path $dir) {
        foreach ($a in (Get-ChildItem -Path $dir -Filter "*.prg" -ErrorAction SilentlyContinue |
                        Where-Object { $_.Name -notmatch '\.bak$' })) {
            foreach ($l in [System.IO.File]::ReadAllLines($a.FullName)) {
                if ($l -match '(?i)^\s*(?:FUNCTION|PROCEDURE)\s+([A-Za-z_]\w*)') { $h[$Matches[1].ToLower()] = $true }
            }
        }
    }
    $script:HelpersUtils = $h
    return $h
}

function Get-CatalogoFuncoesProjeto {
    # Catalogo usado pelo Pattern #192.
    #   Globais  = FUNCTION/PROCEDURE fora de DEFINE CLASS  -> chamavel sem THIS.
    #   Metodos  = FUNCTION/PROCEDURE dentro de DEFINE CLASS -> exige THIS.
    #   Declares = DECLARE <tipo> <Nome> IN <dll> (API externa)
    #
    # Varrer projeto\app custa ~5s. O sweep roda 831 arquivos em runspaces
    # separados, e o cache em memoria (script:scope) nao atravessa runspace -
    # sem cache em DISCO o sweep pagaria ~70 min so nisto. O cache tem TTL curto
    # e, quando um candidato parece indefinido, o Pattern #192 ainda revalida o
    # nome direto no disco (Test-FuncaoGlobalDefinida) antes de acusar: cache
    # velho nunca vira aviso falso, no maximo um trabalho extra pontual.
    if ($null -ne $script:CatalogoFuncoes) { return $script:CatalogoFuncoes }

    $arqCache = Join-Path $env:TEMP "4c_catalogo_funcoes.xml"
    if (Test-Path $arqCache) {
        $idade = (Get-Date) - (Get-Item $arqCache).LastWriteTime
        # o cache tambem expira se utils*.prg (onde vivem os helpers globais)
        # mudou depois dele - assim helper recem-criado/removido nunca fica escondido
        $mtimeUtils = [datetime]::MinValue
        foreach ($u in (Get-ChildItem -Path (Join-Path $PSScriptRoot "..\projeto\app\utils") -Filter "*.prg" -ErrorAction SilentlyContinue)) {
            if ($u.LastWriteTime -gt $mtimeUtils) { $mtimeUtils = $u.LastWriteTime }
        }
        if ($idade.TotalMinutes -lt 20 -and (Get-Item $arqCache).LastWriteTime -ge $mtimeUtils) {
            try {
                $script:CatalogoFuncoes = Import-Clixml $arqCache
                return $script:CatalogoFuncoes
            } catch { }
        }
    }

    $globais = @{}; $metodos = @{}; $declares = @{}
    $raiz = Join-Path (Get-RaizRepo4c) "projeto\app"
    if (Test-Path $raiz) {
        $arqs = Get-ChildItem -Path $raiz -Recurse -Filter "*.prg" -ErrorAction SilentlyContinue |
                Where-Object { $_.Name -notmatch '\.bak$' }
        foreach ($a in $arqs) {
            $dentro = $false
            foreach ($l in [System.IO.File]::ReadAllLines($a.FullName)) {
                if ($l -match '(?i)^\s*DEFINE\s+CLASS\s') { $dentro = $true }
                if ($l -match '(?i)^\s*ENDDEFINE')        { $dentro = $false }
                if ($l -match '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?(?:FUNCTION|PROCEDURE)\s+([A-Za-z_]\w*)') {
                    if ($dentro) { $metodos[$Matches[1].ToLower()] = $true } else { $globais[$Matches[1].ToLower()] = $true }
                }
                if ($l -match '(?i)\bDECLARE\s+\w+\s+([A-Za-z_]\w*)\s+IN\s') { $declares[$Matches[1].ToLower()] = $true }
            }
        }
    }
    $script:CatalogoFuncoes = @{ Globais = $globais; Metodos = $metodos; Declares = $declares }
    try { $script:CatalogoFuncoes | Export-Clixml -Path $arqCache -Force } catch { }
    return $script:CatalogoFuncoes
}

function Test-FuncaoGlobalDefinida {
    # Revalidacao EXATA de um unico nome direto no disco, usada pelo Pattern
    # #192 quando o catalogo (possivelmente cacheado) diz que o nome nao existe.
    # Retorna 'GLOBAL', 'METODO' ou '' (nao encontrado).
    param([string]$Nome)

    $raiz = Join-Path (Get-RaizRepo4c) "projeto\app"
    if (-not (Test-Path $raiz)) { return '' }
    $alvo = $Nome.ToLower()

    $arqs = Get-ChildItem -Path $raiz -Recurse -Filter "*.prg" -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -notmatch '\.bak$' }
    foreach ($a in $arqs) {
        $texto = [System.IO.File]::ReadAllText($a.FullName)
        if ($texto -notmatch ('(?im)^\s*(?:PROTECTED\s+|HIDDEN\s+)?(?:FUNCTION|PROCEDURE)\s+' + [regex]::Escape($Nome) + '\b')) { continue }
        $dentro = $false
        foreach ($l in ($texto -split "`r?`n")) {
            if ($l -match '(?i)^\s*DEFINE\s+CLASS\s') { $dentro = $true }
            if ($l -match '(?i)^\s*ENDDEFINE')        { $dentro = $false }
            if ($l -match '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?(?:FUNCTION|PROCEDURE)\s+([A-Za-z_]\w*)') {
                if ($Matches[1].ToLower() -eq $alvo) { if ($dentro) { return 'METODO' } else { return 'GLOBAL' } }
            }
        }
    }
    return ''
}

function Corrigir-ChamadaFuncaoNaoDefinida {
    # Pattern #192 (Erro154, 2026-09-09) - WARNING-only.
    #
    # Chamada "nua" (sem THIS. e sem ponto) a um nome do NAMESPACE DE HELPERS do
    # projeto que nao existe como funcao global. Em VFP9 isso nao quebra a
    # compilacao: o erro so aparece em RUNTIME, quando o usuario clica no botao,
    # como "File 'nomedafuncao.prg' does not exist."
    #
    # Duas familias:
    #   NAO-DEFINIDA    - helper que o migrador inventou e nunca definiu.
    #                     Fix: DEFINIR em projeto\app\utils\functions.prg (que o
    #                     config.prg ja carrega), ou trocar por helper existente.
    #                     Origem: ConverterParaLogico, chamado em 6 BOs (BchBO,
    #                     BlqBO, DCCBO, OETBO, sigpdmp6BO, sigpres2BO) sem
    #                     existir em lugar nenhum - 17 call sites.
    #   METODO-SEM-THIS - metodo da propria classe chamado sem o THIS.
    #                     (CLAUDE.md regra #8). Fix: prefixar com THIS.
    #
    # ESCOPO: so nomes com prefixo de helper do projeto (Converter/Tratar/
    # Formatar/Validar/Obter/Carregar/...). Restringir ao namespace eh o que da
    # ZERO falso positivo: nome de cursor (TmpX/CsX/CrX), palavra de SQL
    # (VALUES/SUM/COUNT) e spec de tipo (C(10), N(6,2)) nunca casam com esses
    # prefixos. A varredura generica de "funcao nao definida" foi testada e
    # produz ~400 falsos positivos - foi descartada de proposito.
    #
    # WARNING-only: a correcao exige decidir ONDE definir o helper e com que
    # semantica (o tipo do valor vem do schema), ou distinguir metodo de helper.
    # Auditoria do projeto inteiro: automation\VerificarFuncoesNaoDefinidas.ps1
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }

    $ns = '^(Converter|Tratar|Formatar|Escapar|Validar|Msg|Mostrar|Calcular|Obter|Gerar|Verificar|Limpar|Preencher|Extrair|Normalizar|Aplicar|Montar|Checar|Carregar|Configurar|Atualizar|Registrar|Executar|Habilitar|Desabilitar|Selecionar|Preparar|Definir|Exibir)[A-Z]'

    # nativas do VFP9 que casariam com os prefixos acima
    $nativas = @{ 'validate' = $true }
    $utils   = Get-HelpersUtils

    # PRE-FILTRO barato: coleta os candidatos (chamada nua com prefixo do
    # namespace) ANTES de montar o catalogo do projeto. Quase todo arquivo tem
    # zero candidatos - chamada de metodo vem com THIS. e leva ponto, entao nao
    # entra aqui - e assim o sweep de 831 arquivos nao paga a varredura de
    # projeto\app (~8s) em cada um deles.
    $candidatos = @()
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i] -replace '\s*&&.*$', ''
        if ($l -match '^\s*\*') { continue }
        if ($l -match '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?(?:FUNCTION|PROCEDURE)\s') { continue }
        $l = $l -replace '"[^"]*"', '""' -replace "'[^']*'", "''"
        if ($l -match '(?i)\bDECLARE\s') { continue }

        foreach ($m in [regex]::Matches($l, '(?:^|[^A-Za-z0-9_.])([A-Za-z_]\w*)\s*\(')) {
            $nome = $m.Groups[1].Value
            if ($nome -notmatch $ns) { continue }
            $kn = $nome.ToLower()
            if ($nativas.ContainsKey($kn) -or $utils.ContainsKey($kn)) { continue }
            $candidatos += [PSCustomObject]@{ Linha = $i + 1; Nome = $nome }
        }
    }
    if ($candidatos.Count -eq 0) { return $Linhas }

    $cat = Get-CatalogoFuncoesProjeto
    if ($cat.Globais.Count -eq 0) { return $Linhas }

    $achados = @()
    foreach ($c in $candidatos) {
        $k = $c.Nome.ToLower()
        if ($cat.Globais.ContainsKey($k) -or $cat.Declares.ContainsKey($k)) { continue }
        # catalogo pode estar cacheado: revalida o nome direto no disco antes de acusar
        $real = Test-FuncaoGlobalDefinida -Nome $c.Nome
        if ($real -eq 'GLOBAL') { continue }
        $tipo = if ($real -eq 'METODO' -or $cat.Metodos.ContainsKey($k)) { 'METODO-SEM-THIS' } else { 'NAO-DEFINIDA' }
        $achados += [PSCustomObject]@{ Linha = $c.Linha; Nome = $c.Nome; Tipo = $tipo }
    }

    if ($achados.Count -eq 0) { return $Linhas }

    foreach ($g in ($achados | Group-Object Nome, Tipo)) {
        $primeiro = $g.Group[0]
        $linhas5  = (($g.Group | Select-Object -First 5 | ForEach-Object { $_.Linha }) -join ', ')
        if ($primeiro.Tipo -eq 'NAO-DEFINIDA') {
            $desc = ("Pattern #192: '" + $primeiro.Nome + "' eh chamada mas NAO existe como funcao global em " +
                     "projeto\app - nem em utils\functions.prg, nem em nenhum outro .prg fora de DEFINE CLASS. " +
                     "Em VFP9 isso compila e so estoura em RUNTIME, quando o usuario aciona o botao: " +
                     "[File '" + $primeiro.Nome.ToLower() + ".prg' does not exist.] Fix: DEFINIR o helper em " +
                     "projeto\app\utils\functions.prg (o config.prg ja carrega esse arquivo), copiando a " +
                     "semantica do legado - ou trocar a chamada por um helper que ja exista (TratarNulo, " +
                     "EscaparSQL, FormatarNumeroSQL, FormatarDataSQL). Helper que le coluna do banco tem de " +
                     "testar VARTYPE antes de comparar: coluna bit do SQL Server chega ao VFP ora como Logico " +
                     "ora como Numerico. Auditoria do projeto: automation\VerificarFuncoesNaoDefinidas.ps1. " +
                     "Origem: Erro154 (2026-09-09, ConverterParaLogico em 6 BOs, 17 call sites).")
        } else {
            $desc = ("Pattern #192: '" + $primeiro.Nome + "' existe como METODO de classe, mas esta sendo " +
                     "chamada SEM o THIS. Sem o prefixo, o VFP9 procura o arquivo externo '" +
                     $primeiro.Nome.ToLower() + ".prg' e estoura em runtime com [does not exist]. " +
                     "Fix: prefixar com THIS. (CLAUDE.md regra #8). Origem: Erro154 (2026-09-09).")
        }
        Add-Correcao -Tipo ("WARN-192-" + $primeiro.Tipo) -Linha $primeiro.Linha `
            -Original ($primeiro.Nome + "(...) em " + $g.Group.Count + " call site(s): linha(s) " + $linhas5) `
            -Corrigido "(REVISAR MANUAL)" -Descricao $desc
        Write-Host ("[Pattern #192] " + $primeiro.Tipo + ": " + $primeiro.Nome + " em " + $g.Group.Count + " call site(s) (linha " + $linhas5 + ")") -ForegroundColor Yellow
    }

    return $Linhas
}

function Get-CatalogoTabelasSchema {
    # Catalogo de tabelas do schema canonico, usado pelo Pattern #193.
    #
    # ENCODING: docs\schema.sql eh UTF-16LE. Get-Content -Raw respeita o BOM;
    # grep/awk/findstr tratam o arquivo como BINARIO e devolvem ZERO
    # SILENCIOSAMENTE - foi assim que o Erro155 gerou o diagnostico falso de
    # "10 tabelas nao existem" quando so 1 faltava. Por isso ha um piso de
    # sanidade: menos de 100 tabelas lidas = falha de leitura, e o pattern se
    # cala em vez de acusar o projeto inteiro.
    #
    # NAO usar tasks\<task>\schema_ascii.sql: eh snapshot congelado na epoca da
    # task (task351 tem 674 tabelas contra 682 do canonico) e faz tabela nova
    # parecer inexistente.
    if ($null -ne $script:CatalogoTabelas) { return $script:CatalogoTabelas }

    $cat = @{}
    $arq = Join-Path (Get-RaizRepo4c) "docs\schema.sql"
    if (Test-Path $arq) {
        try {
            $texto = Get-Content $arq -Raw
            foreach ($m in [regex]::Matches($texto, '(?i)CREATE TABLE \[dbo\]\.\[([A-Za-z0-9_]+)\]')) {
                $cat[$m.Groups[1].Value.ToLower()] = $true
            }
        } catch { }
    }
    if ($cat.Count -lt 100) { $cat = @{} }   # leitura falhou: nao acusar nada
    $script:CatalogoTabelas = $cat
    return $cat
}

function Corrigir-TabelaInexistenteNoSchema {
    # Pattern #193 (Erro155, 2026-09-09) - WARNING-only.
    #
    # BO referenciando em FROM/INTO/UPDATE/DELETE uma tabela que nao existe no
    # schema canonico. Nao quebra compilacao: o erro vem do SQL Server em
    # RUNTIME, ao abrir a tela - "Nome de objeto 'SigCdXxx' invalido."
    #
    # WARNING-only, e de proposito: a tabela certa NAO se adivinha. Antes de
    # mexer no codigo eh obrigatorio conferir o CODIGO LEGADO
    # (tasks\<task>\*_form_codigo_fonte.txt). Se o legado usa o MESMO nome, o
    # migrado esta fiel e a lacuna eh de BANCO/ambiente (tabela a criar ou
    # importar) - trocar o BO para outra tabela violaria o PILAR 2 e gravaria
    # dado no lugar errado.
    #
    # Auditoria do projeto: automation\VerificarTabelasInexistentes.ps1
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    $nomeArq = Split-Path -Leaf $Arquivo
    if ($nomeArq -notmatch '(?i)BO\.prg$') { return $Linhas }

    # pre-filtro barato: so monta o catalogo se houver referencia a tabela Sig*
    $temRef = $false
    foreach ($l in $Linhas) {
        if ($l -match '(?i)\b(?:FROM|INTO|UPDATE|DELETE\s+FROM)\s+Sig[A-Za-z0-9_]+') { $temRef = $true; break }
    }
    if (-not $temRef) { return $Linhas }

    $cat = Get-CatalogoTabelasSchema
    if ($cat.Count -eq 0) { return $Linhas }

    $achados = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i] -replace '\s*&&.*$', ''
        if ($l -match '^\s*\*') { continue }
        foreach ($m in [regex]::Matches($l, '(?i)\b(?:FROM|INTO|UPDATE|DELETE\s+FROM)\s+(Sig[A-Za-z0-9_]+)')) {
            $t = $m.Groups[1].Value
            if ($cat.ContainsKey($t.ToLower())) { continue }
            if (-not $achados.ContainsKey($t)) { $achados[$t] = @() }
            $achados[$t] += ($i + 1)
        }
    }
    if ($achados.Count -eq 0) { return $Linhas }

    foreach ($t in ($achados.Keys | Sort-Object)) {
        $lns = (($achados[$t] | Select-Object -First 5) -join ', ')
        Add-Correcao -Tipo "WARN-193-TABELA-INEXISTENTE-NO-SCHEMA" -Linha $achados[$t][0] `
            -Original ($t + " referenciada em " + $achados[$t].Count + " ponto(s): linha(s) " + $lns) `
            -Corrigido "(REVISAR MANUAL)" `
            -Descricao ("Pattern #193: a tabela '" + $t + "' nao existe no schema canonico (docs\schema.sql). " +
                "Isso nao quebra a compilacao - o erro vem do SQL Server em RUNTIME, ao abrir a tela: " +
                "[Nome de objeto '" + $t + "' invalido.] ANTES de mexer no codigo, conferir o CODIGO LEGADO em " +
                "tasks\<task>\*_form_codigo_fonte.txt: se o legado usa o MESMO nome, o migrado esta FIEL e a " +
                "lacuna eh de BANCO/ambiente (tabela a criar ou importar) - apontar o BO para outra tabela " +
                "violaria o PILAR 2 e gravaria dado no lugar errado. Se o legado usa outro nome, corrigir para " +
                "o nome do legado. NUNCA validar schema com grep/awk direto em docs\schema.sql: o arquivo eh " +
                "UTF-16LE e essas ferramentas devolvem ZERO ocorrencias silenciosamente, fazendo tabela " +
                "existente parecer inexistente. Tambem nao usar tasks\<task>\schema_ascii.sql como verdade: eh " +
                "snapshot congelado (task351 tem 674 tabelas contra 682 do canonico). Auditoria: " +
                "automation\VerificarTabelasInexistentes.ps1. Origem: Erro155 (2026-09-09, FormBlq).")
        Write-Host ("[Pattern #193] tabela fora do schema: " + $t + " (linha " + $lns + ")") -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-EvaluateAtribuicaoQueNaoAtribui {
    # Pattern #194 (Erro155, 2026-09-09) - AUTO-FIX (forma segura) + WARNING.
    #
    # EVALUATE() AVALIA uma expressao e devolve o valor; ele NAO executa
    # atribuicao. Entao
    #
    #     EVALUATE("loc_oCnt." + par_cTxtDesc + ".Value = ''")
    #
    # nao limpa nada: o VFP monta a string, enxerga uma COMPARACAO
    # (obj.prop.Value = '') , avalia como .T./.F. e joga o resultado fora. Sem
    # erro, sem aviso - o campo simplesmente nunca muda. Comprovado no VFP9:
    #     antes:            [ABC]
    #     depois EVALUATE:  [ABC]
    #     depois STORE TO:  []
    #
    # A forma correta de atribuir a um nome montado em tempo de execucao eh
    # STORE <valor> TO (<expressao que resulta no nome>):
    #
    #     STORE "" TO ("loc_oCnt." + par_cTxtDesc + ".Value")
    #
    # ATENCAO: EVALUATE continua CERTO para LEITURA -
    #     loc_c = EVALUATE("loc_oCnt." + par_cTxtCon + ".Value")
    #     IF EVALUATE("VARTYPE(loc_oCnt." + par_cTxtDesc + ")") = "O"
    # O pattern so mexe quando o sinal de igual esta DENTRO da string montada,
    # que eh o unico caso em que a intencao era atribuir.
    #
    # AUTO-FIX so na forma segura, em que o valor depois do '=' eh string
    # vazia ('' ou "") ou um identificador simples (variavel/propriedade). Valor
    # com concatenacao, chamada de funcao ou aspas internas vira WARNING - a
    # reescrita ai exige ler o contexto.
    #
    # Origem: Erro155 (2026-09-09, Formlch) - 4 sites, 3 deles pre-existentes. O
    # pior calava a descricao do GRUPO nos 7 containers do form.
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $rx = [regex]'(?i)EVALUATE\(\s*(?<expr>"[^"]*"(?:\s*\+\s*[A-Za-z_]\w*(?:\.\w+)*\s*\+\s*"[^"]*")*)\s*\)'

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $l = $Linhas[$i]
        if ($l -notmatch '(?i)EVALUATE\s*\(') { continue }
        if ($l -match '^\s*\*') { continue }

        $m = $rx.Match($l)
        if (-not $m.Success) { continue }

        $expr = $m.Groups['expr'].Value

        # o '=' tem de estar DENTRO do ULTIMO literal da concatenacao
        $ultAspas = $expr.LastIndexOf('"')
        if ($ultAspas -lt 1) { continue }
        $iniUlt = $expr.LastIndexOf('"', $ultAspas - 1)
        if ($iniUlt -lt 0) { continue }
        $ultimo = $expr.Substring($iniUlt + 1, $ultAspas - $iniUlt - 1)

        $mi = [regex]::Match($ultimo, '^(?<alvo>[^=<>!]*?)\s*=\s*(?<valor>.*)$')
        if (-not $mi.Success) { continue }
        $alvo  = $mi.Groups['alvo'].Value
        $valor = $mi.Groups['valor'].Value.Trim()
        if ([string]::IsNullOrWhiteSpace($alvo)) { continue }

        $novoExpr = $expr.Substring(0, $iniUlt + 1) + $alvo + '"'

        # forma segura?
        $valorPS = $null
        if ($valor -eq "''" -or $valor -eq '""') { $valorPS = '""' }
        elseif ($valor -match '^[A-Za-z_]\w*(\.\w+)*$') { $valorPS = $valor }

        if ($null -eq $valorPS) {
            Add-Correcao -Tipo "WARN-194-EVALUATE-NAO-ATRIBUI" -Linha ($i + 1) `
                -Original $l.Trim() -Corrigido "(REVISAR MANUAL)" `
                -Descricao ("Pattern #194: EVALUATE() AVALIA e devolve valor, NAO atribui - o campo nunca muda, " +
                    "sem erro e sem aviso. Trocar por STORE <valor> TO (<expressao do nome>). O valor aqui nao eh " +
                    "string vazia nem identificador simples, entao a reescrita exige ler o contexto. " +
                    "EVALUATE continua CERTO para LEITURA. Origem: Erro155 (2026-09-09, Formlch).")
            Write-Host "[Pattern #194] EVALUATE-atribuicao (revisar) linha $($i + 1)" -ForegroundColor Yellow
            continue
        }

        $indent = ''
        if ($l -match '^(\s*)') { $indent = $Matches[1] }
        $nova = $indent + 'STORE ' + $valorPS + ' TO (' + $novoExpr + ')'

        Add-Correcao -Tipo "EVALUATE_NAO_ATRIBUI" -Linha ($i + 1) `
            -Original $l.Trim() -Corrigido $nova.Trim() `
            -Descricao ("Pattern #194: EVALUATE() AVALIA e devolve valor, NAO atribui - a linha original nunca " +
                "mudava o campo, silenciosamente (o VFP so avaliava a comparacao e descartava). Trocado por " +
                "STORE ... TO (...), a forma correta de atribuir a nome montado em tempo de execucao. " +
                "Origem: Erro155 (2026-09-09, Formlch - 4 sites, 3 pre-existentes; o pior calava a descricao do " +
                "grupo nos 7 containers).")
        Write-Host "[Pattern #194] EVALUATE-atribuicao corrigida na linha $($i + 1)" -ForegroundColor Green
        $Linhas[$i] = $nova
    }

    return $Linhas
}

function Corrigir-FaixaCabecalhoDepoisDosBotoes {
    # Pattern #195 (Erro156, 2026-09-09) - AUTO-FIX + WARNING.
    #
    # Na pagina DADOS, a faixa cinza do cabecalho tem de ser o PRIMEIRO
    # AddObject (CLAUDE.md #11). Os containers de botao ficam em Top=29..33,
    # DENTRO da area da faixa (Top=29..31, Height=80), entao so aparecem se
    # forem criados DEPOIS dela. Com a ordem invertida a faixa desenha por cima
    # e o usuario ve o cabecalho comendo Confirmar/Encerrar - no Erro156 sobrava
    # so a lasca dos ~10px que passam da altura da faixa.
    #
    # DUAS COISAS TRATADAS:
    #   (A) ordem invertida -> move o bloco da faixa para antes do 1o container
    #       de botao (AUTO-FIX)
    #   (B) faixa com labels PELADOS -> .AddObject("lbl_4c_Sombra","Label") sem
    #       nenhuma propriedade (injecao do Erro152 que ficou pela metade): o
    #       Caption ate era setado no Init, mas o titulo saia como label default
    #       minusculo, preto sobre cinza (WARNING - os valores vem da faixa da
    #       pagina Lista do proprio form)
    #
    # DETECCAO SEMPRE por BackColor=RGB(100,100,100) + Height>=60, NUNCA pelo
    # nome: 8 forms chamam a faixa de cnt_4c_Sombra e o Formpgr usa
    # cnt_4c_Cabecalho para um container de CAMPOS (CLAUDE.md #11).
    #
    # EXCECAO que NAO pode ser tocada: pagina com PageFrame/Container interno que
    # cobre tudo (Formgpd.pgf_4c_Divisoes). Ali a faixa vem DEPOIS de proposito e
    # a barra de botoes eh trazida para frente com ZOrder(0). O guard eh a
    # presenca de ZOrder(0) no mesmo metodo - sem ele o pattern "corrigiria" um
    # form que estava certo.
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }
    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    if ((Split-Path -Leaf $Arquivo) -notlike 'Form*.prg') { return $Linhas }

    $ini = -1
    $fim = $Linhas.Count
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)PROCEDURE\s+ConfigurarPaginaDados') { $ini = $i; break }
    }
    if ($ini -lt 0) { return $Linhas }
    for ($i = $ini + 1; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s') { $fim = $i; break }
    }

    $iCab = -1
    $iBtn = -1
    $nomeCab = ''
    for ($i = $ini; $i -lt $fim; $i++) {
        if ($Linhas[$i] -match '(?i)AddObject\s*\(\s*"(\w+)"\s*,\s*"Container"') {
            $nome = $Matches[1]
            $alt = 0
            $cor = $false
            $lim = [Math]::Min($i + 25, $fim)
            for ($j = $i + 1; $j -lt $lim; $j++) {
                if ($Linhas[$j] -match '(?i)AddObject\s*\(\s*"\w+"\s*,\s*"Container"') { break }
                if ($Linhas[$j] -match '(?i)^\s*\.BackColor\s*=\s*RGB\(\s*100\s*,\s*100\s*,\s*100\s*\)') { $cor = $true }
                if ($Linhas[$j] -match '(?i)^\s*\.Height\s*=\s*(\d+)' -and $alt -eq 0) { $alt = [int]$Matches[1] }
            }
            if ($cor -and $alt -ge 60) {
                if ($iCab -lt 0) { $iCab = $i; $nomeCab = $nome }
            }
            elseif ($nome -match '(?i)(Botoes|Salva|Saida)') {
                if ($iBtn -lt 0) { $iBtn = $i }
            }
        }
    }
    if ($iCab -lt 0) { return $Linhas }

    $indent = ($Linhas[$iCab] -replace '^(\s*).*$', '$1').Length
    $fimCab = -1
    for ($j = $iCab + 1; $j -lt $fim; $j++) {
        if ($Linhas[$j] -match '^\s*ENDWITH\s*$') {
            $ind = ($Linhas[$j] -replace '^(\s*).*$', '$1').Length
            if ($ind -eq $indent) { $fimCab = $j; break }
        }
    }
    if ($fimCab -lt 0) {
        Add-Correcao -Tipo "WARN-195-FAIXA-BLOCO-MAL-FORMADO" -Linha ($iCab + 1) `
            -Original ("faixa '" + $nomeCab + "' sem ENDWITH pareado") -Corrigido "(REVISAR MANUAL)" `
            -Descricao "Pattern #195: nao consegui delimitar o bloco da faixa; ordem e labels nao foram avaliados."
        Write-Host "[Pattern #195] bloco da faixa mal formado (linha $($iCab + 1))" -ForegroundColor Yellow
        return $Linhas
    }

    foreach ($lbl in @('lbl_4c_Sombra', 'lbl_4c_Titulo')) {
        for ($j = $iCab; $j -le $fimCab; $j++) {
            $rx = '(?i)^\s*\.AddObject\("' + $lbl + '"\s*,\s*"Label"\)\s*$'
            if ($Linhas[$j] -match $rx) {
                $prox = ''
                if (($j + 1) -le $fimCab) { $prox = $Linhas[$j + 1] }
                if ($prox -notmatch '(?i)^\s*WITH\s') {
                    Add-Correcao -Tipo "WARN-195-FAIXA-LABEL-SEM-PROPRIEDADES" -Linha ($j + 1) `
                        -Original ($lbl + " criado sem nenhuma propriedade") -Corrigido "(REVISAR MANUAL)" `
                        -Descricao ("Pattern #195: a faixa da pagina Dados cria '" + $lbl + "' com AddObject e nao " +
                            "configura nada. Sem Top/Left/fonte/cor o titulo sai como label default minusculo, preto " +
                            "sobre cinza, mesmo com o Caption setado no Init - injecao do Erro152 que ficou pela " +
                            "metade. Copiar o bloco canonico da faixa da pagina Lista do proprio form (CLAUDE.md #11): " +
                            "Sombra Top=15 ForeColor RGB(0,0,0); Titulo Top=18 ForeColor RGB(255,255,255); ambos " +
                            "Left=10, Width=THIS.Width, Tahoma 16 bold, BackStyle=0, AutoSize=.F. " +
                            "Origem: Erro156 (2026-09-09, FormCat).")
                    Write-Host "[Pattern #195] $lbl sem propriedades (linha $($j + 1))" -ForegroundColor Yellow
                }
            }
        }
    }

    if ($iBtn -lt 0 -or $iCab -lt $iBtn) { return $Linhas }

    for ($j = $ini; $j -lt $fim; $j++) {
        if ($Linhas[$j] -match '(?i)\.ZOrder\s*\(\s*0\s*\)') {
            Write-Host "[Pattern #195] faixa depois dos botoes, mas ha ZOrder(0) - excecao legitima, nao tocado" -ForegroundColor DarkGray
            return $Linhas
        }
    }

    $iniCab = $iCab
    if ($iCab -gt 0 -and $Linhas[$iCab - 1] -match '^\s*\*') { $iniCab = $iCab - 1 }
    $destino = $iBtn
    if ($iBtn -gt 0 -and $Linhas[$iBtn - 1] -match '^\s*\*') { $destino = $iBtn - 1 }

    $lista = New-Object System.Collections.Generic.List[string]
    $Linhas | ForEach-Object { $lista.Add($_) }
    $bloco = $lista.GetRange($iniCab, $fimCab - $iniCab + 1)
    $temBranco = $false
    if (($fimCab + 1) -lt $lista.Count) { $temBranco = [string]::IsNullOrWhiteSpace($lista[$fimCab + 1]) }
    $qtd = ($fimCab - $iniCab + 1)
    if ($temBranco) { $qtd = $qtd + 1 }
    $lista.RemoveRange($iniCab, $qtd)
    $novo = New-Object System.Collections.Generic.List[string]
    $bloco | ForEach-Object { $novo.Add($_) }
    $novo.Add('')
    $lista.InsertRange($destino, [string[]]$novo)

    Add-Correcao -Tipo "FAIXA_CABECALHO_DEPOIS_DOS_BOTOES" -Linha ($iCab + 1) `
        -Original ("faixa '" + $nomeCab + "' criada na linha " + ($iCab + 1) + ", depois do container de botao da linha " + ($iBtn + 1)) `
        -Corrigido ("faixa movida para antes da linha " + ($destino + 1)) `
        -Descricao ("Pattern #195: na pagina Dados a faixa do cabecalho tem de ser o PRIMEIRO AddObject " +
            "(CLAUDE.md #11). Os containers de botao ficam em Top=29..33, DENTRO da area da faixa " +
            "(Top=29..31, Height=80), e so aparecem se criados DEPOIS dela. Com a ordem invertida a faixa " +
            "desenha por cima e come Confirmar/Encerrar. Excecao respeitada: pagina com PageFrame interno que " +
            "cobre tudo, onde a faixa vem depois de proposito e a barra de botoes usa ZOrder(0) - nesse caso o " +
            "pattern nao mexe. Origem: Erro156 (2026-09-09, FormCAD e FormCat).")
    Write-Host "[Pattern #195] faixa movida para antes dos botoes (era linha $($iCab + 1))" -ForegroundColor Green

    return $lista.ToArray()
}

function Corrigir-TtodEmValorQuePodeSerDate {
    # Pattern #197 (Erro157, 2026-09-10, FormCCJ/CCJBO) - AUTO-FIX.
    #
    # TTOD() SO aceita DATETIME. Passar um DATE dispara, em RUNTIME, o erro 11
    # do VFP9: "Function argument value, type, or count is invalid." Compila
    # limpo - o usuario so descobre ao clicar o botao.
    #
    # A armadilha eh que o MESMO campo chega com tipos DIFERENTES conforme o
    # caminho, e o codigo migrado costuma ver so um deles:
    #   - TextBox criado com `.Value = {}`            -> DATE     (modo INCLUIR)
    #   - coluna `datetime` do SQL Server via SQLEXEC -> DATETIME (modo ALTERAR)
    #   - cursor VFP com coluna declarada `D`         -> DATE
    # No Erro157 o legado fazia `Ttod(Get_DataBase.Value)` e funcionava porque
    # la o TextBox tinha `ControlSource = crSigCdCcj.data_base` (datetime). No
    # migrado o TextBox nasce com `{}` (DATE) e o mesmo TTOD explodia - a tela
    # de Calculo de Juros nao gravava nada, so o messagebox de erro 11.
    #
    # FIX: trocar TTOD() por ConverterParaData() (utils\functions.prg), que
    # normaliza DATE/DATETIME/CHAR para DATE. Para DATETIME o resultado eh
    # identico ao TTOD; para DATE deixa de estourar. Nao ha regressao possivel:
    # todo caso que hoje funciona continua com o mesmo valor.
    #
    # ESCOPO ESTREITO DE PROPOSITO - so mexe quando o argumento pode ser DATE:
    #   (a) raiz THIS. / THISFORM.        -> propriedade de BO ou controle
    #   (b) variavel par_* / loc_* sem ponto -> parametro/local
    #   (c) cadeia terminada em .Value       -> valor de controle
    #   (d) loc_oBO.this_*                   -> propriedade de BO por referencia
    # `TTOD(<alias>.<coluna>)` NAO eh tocado: coluna vinda de SQLEXEC eh
    # datetime e a reescrita seria ruido em ~100 sites. Tambem NUNCA mexe em
    # linha de SELECT/INDEX ON (UDF dentro de SQL/indice muda plano e quebra
    # Rushmore) nem em linha que ja se protege com VARTYPE.
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # functions.prg DEFINE o helper e usa TTOD legitimamente la dentro
    if (-not [string]::IsNullOrEmpty($Arquivo)) {
        if ((Split-Path -Leaf $Arquivo) -ieq 'functions.prg') { return $Linhas }
    }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ([string]::IsNullOrWhiteSpace($linha)) { continue }
        if ($linha -notmatch '(?i)\bTTOD\s*\(') { continue }

        $trim = $linha.TrimStart()
        if ($trim.StartsWith('*')) { continue }
        if ($linha -match '(?i)\bVARTYPE\b') { continue }
        if ($linha -match '(?i)\bConverterParaData\b') { continue }
        # SQL / indice: UDF ali muda plano de consulta e quebra Rushmore
        if ($linha -match '(?i)(^|\s)(SELECT|INDEX\s+ON|GROUP\s+BY|ORDER\s+BY)\b') { continue }

        $linhaOriginal = $linha
        $mudou = $false
        $pos = 0

        while ($true) {
            $m = [regex]::Match($linha.Substring($pos), '(?i)\bTTOD\s*\(')
            if (-not $m.Success) { break }

            $inicioTok = $pos + $m.Index
            $abre = $pos + $m.Index + $m.Length - 1   # posicao do '('

            # argumento com parenteses balanceados
            $nivel = 0
            $fecha = -1
            $emAspas = ''
            for ($k = $abre; $k -lt $linha.Length; $k++) {
                $ch = $linha[$k]
                if ($emAspas -ne '') {
                    if ($ch -eq $emAspas) { $emAspas = '' }
                    continue
                }
                if ($ch -eq '"' -or $ch -eq "'") { $emAspas = $ch; continue }
                if ($ch -eq '(') { $nivel++ }
                elseif ($ch -eq ')') {
                    $nivel--
                    if ($nivel -eq 0) { $fecha = $k; break }
                }
            }
            if ($fecha -lt 0) { break }   # continuacao de linha - deixa quieto

            $arg = $linha.Substring($abre + 1, $fecha - $abre - 1).Trim()

            # desembrulha um NVL(<alvo>, <default>) externo
            $alvo = $arg
            $mNvl = [regex]::Match($alvo, '(?i)^NVL\s*\(')
            if ($mNvl.Success) {
                $n2 = 0
                for ($k = $mNvl.Length - 1; $k -lt $alvo.Length; $k++) {
                    $ch = $alvo[$k]
                    if ($ch -eq '(') { $n2++ }
                    elseif ($ch -eq ')') { $n2-- ; if ($n2 -eq 0) { break } }
                    elseif ($ch -eq ',' -and $n2 -eq 1) {
                        $alvo = $alvo.Substring($mNvl.Length, $k - $mNvl.Length).Trim()
                        break
                    }
                }
            }

            # primeira cadeia de identificadores do alvo
            $mCad = [regex]::Match($alvo, '^[A-Za-z_][A-Za-z0-9_]*(\.[A-Za-z_][A-Za-z0-9_]*)*')
            $aplica = $false
            if ($mCad.Success) {
                $cadeia = $mCad.Value
                if ($cadeia -imatch '^(THIS|THISFORM)\.') { $aplica = $true }
                elseif ($cadeia -imatch '^(par_|loc_)[A-Za-z0-9_]*$') { $aplica = $true }
                elseif ($cadeia -imatch '\.Value$') { $aplica = $true }
                elseif ($cadeia -imatch '^(par_|loc_)[A-Za-z0-9_]*\.this_') { $aplica = $true }
            }

            if ($aplica) {
                $linha = $linha.Substring(0, $inicioTok) + 'ConverterParaData' + $linha.Substring($inicioTok + 4)
                $mudou = $true
                $pos = $inicioTok + 'ConverterParaData'.Length
            }
            else {
                $pos = $abre + 1
            }
        }

        if ($mudou) {
            $Linhas[$i] = $linha
            Add-Correcao -Tipo "TTOD_EM_VALOR_QUE_PODE_SER_DATE" -Linha ($i + 1) `
                -Original $linhaOriginal.Trim() -Corrigido $linha.Trim() `
                -Descricao ("Pattern #197: TTOD() so aceita DATETIME - com um DATE dispara em RUNTIME o erro 11 " +
                    "'Function argument value, type, or count is invalid.' O mesmo campo chega como DATE " +
                    "(TextBox criado com .Value = {}, cursor VFP com coluna D) ou DATETIME (coluna datetime via " +
                    "SQLEXEC) conforme o modo do form, entao o codigo funciona em ALTERAR e explode em INCLUIR. " +
                    "Trocado por ConverterParaData() (utils\functions.prg), que normaliza os dois - para DATETIME " +
                    "o resultado eh identico ao TTOD. Origem: Erro157 (2026-09-10, FormCCJ/CCJBO 'Calculo de Juros').")
            Write-Host "[Pattern #197] TTOD -> ConverterParaData (linha $($i + 1))" -ForegroundColor Green
        }
    }

    return $Linhas
}

function Corrigir-ColumnAddObjectSemCurrentControl {
    # Pattern #198 (Erro158, 2026-09-10, FormCco) - AUTO-FIX.
    #
    # Column.AddObject("opt_4c_Tipos", "OptionGroup") CRIA o objeto e NAO o
    # exibe: a coluna continua desenhando o Text1 dela. O controle existe,
    # responde a PEMSTATUS e nunca aparece na tela - o usuario ve o valor cru
    # numa caixa de texto e nao tem como marcar nada.
    #
    # Quem decide o controle que a coluna desenha eh Column.CurrentControl
    # (default "Text1"), e ele tem de receber o NOME exato passado ao AddObject.
    # Junto vai Sparse = .F., senao o controle so aparece na LINHA ATIVA.
    #
    # No Erro158 o OptionGroup Inserir/Excluir/Nenhum da coluna Tipo do
    # grd_4c_Motivos foi criado na migracao e nunca apareceu: a tela de
    # Classificacao de Contas nao tinha como cadastrar o motivo.
    #
    # DETECCAO conservadora: so classes que se distinguem visualmente do Text1
    # (OptionGroup/CheckBox/ComboBox/Spinner/EditBox). O guard eh procurar
    # CurrentControl = "<nome>" em QUALQUER lugar do arquivo - assim um form que
    # ja resolve por outro caminho (variavel intermediaria, outro alias do mesmo
    # grid) nunca eh tocado.
    #
    # INJECAO depois do ENDWITH que fecha o bloco de configuracao do controle,
    # nunca no meio dele (ver memoria sobre injetar apos ENDWITH).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $rxAdd = '^(?<ind>\s*)(?<path>[A-Za-z_][\w.]*\.Column\d+)\.AddObject\(\s*"(?<nome>[^"]+)"\s*,\s*"(?<classe>OptionGroup|CheckBox|ComboBox|Spinner|EditBox)"\s*\)\s*$'
    $texto = $Linhas -join "`n"

    $lista = New-Object System.Collections.Generic.List[string]
    $Linhas | ForEach-Object { $lista.Add($_) }

    # de tras para frente: injetar nao desloca os indices ainda por examinar
    for ($i = $lista.Count - 1; $i -ge 0; $i--) {
        $m = [regex]::Match($lista[$i], $rxAdd, 'IgnoreCase')
        if (-not $m.Success) { continue }

        $ind    = $m.Groups['ind'].Value
        $path   = $m.Groups['path'].Value
        $nome   = $m.Groups['nome'].Value
        $classe = $m.Groups['classe'].Value

        # ja existe CurrentControl apontando para este controle? nao mexe
        $rxCur = 'CurrentControl\s*=\s*"' + [regex]::Escape($nome) + '"'
        if ([regex]::IsMatch($texto, $rxCur, 'IgnoreCase')) { continue }

        # ponto de injecao: depois do ENDWITH que fecha "WITH <path>.<nome>",
        # se esse WITH existir logo abaixo; senao logo apos o AddObject
        $destino = $i
        $rxWith  = '^\s*WITH\s+' + [regex]::Escape($path + '.' + $nome) + '\s*$'
        for ($j = $i + 1; $j -lt [Math]::Min($i + 6, $lista.Count); $j++) {
            if ([string]::IsNullOrWhiteSpace($lista[$j])) { continue }
            if ([regex]::IsMatch($lista[$j], $rxWith, 'IgnoreCase')) {
                $nivel = 0
                for ($k = $j; $k -lt $lista.Count; $k++) {
                    if ($lista[$k] -match '^\s*WITH\s')    { $nivel++ }
                    if ($lista[$k] -match '^\s*ENDWITH\s*$') {
                        $nivel--
                        if ($nivel -eq 0) { $destino = $k; break }
                    }
                }
            }
            break
        }

        $jaSparse = [regex]::IsMatch($texto, [regex]::Escape($path) + '\.Sparse\s*=', 'IgnoreCase')

        $novo = New-Object System.Collections.Generic.List[string]
        $novo.Add('')
        $novo.Add($ind + '*-- CurrentControl: sem isto a coluna continua desenhando o Text1 e o')
        $novo.Add($ind + '*-- ' + $classe + ' acima NUNCA aparece (CorretorAutomatico #198)')
        $novo.Add($ind + $path + '.CurrentControl = "' + $nome + '"')
        if (-not $jaSparse) {
            $novo.Add($ind + $path + '.Sparse         = .F.')
        }
        $lista.InsertRange($destino + 1, [string[]]$novo)

        Add-Correcao -Tipo "COLUMN_ADDOBJECT_SEM_CURRENTCONTROL" -Linha ($i + 1) `
            -Original ($path + '.AddObject("' + $nome + '", "' + $classe + '") sem CurrentControl') `
            -Corrigido ($path + '.CurrentControl = "' + $nome + '"' + $(if (-not $jaSparse) { ' + Sparse = .F.' } else { '' })) `
            -Descricao ("Pattern #198: Column.AddObject CRIA o controle mas NAO o exibe - a coluna continua " +
                "desenhando o Text1 dela. O controle existe, responde a PEMSTATUS e nunca aparece: o usuario ve o " +
                "valor cru numa caixa de texto e nao tem como marcar nada. Quem escolhe o controle desenhado eh " +
                "Column.CurrentControl (default 'Text1'), que precisa do nome exato passado ao AddObject; junto vai " +
                "Sparse = .F., senao o controle so aparece na linha ativa. Conferir tambem Column.ReadOnly = .F. " +
                "DEPOIS do Grid.ReadOnly quando o campo for editavel. Origem: Erro158 (2026-09-10, FormCco " +
                "'Cadastro de Classificacao de Contas').")
        Write-Host "[Pattern #198] CurrentControl injetado para '$nome' (linha $($i + 1))" -ForegroundColor Green
    }

    return $lista.ToArray()
}

function Corrigir-MaxLengthCopiadoDoWidth {
    # Pattern #199 (Erro158, 2026-09-10, FormCco) - WARNING-only.
    #
    # O migrador copia o Width do controle (PIXEL) para o MaxLength (CARACTERE).
    # Sao numeros vizinhos no mesmo bloco WITH e nao tem nenhuma relacao. Em
    # FormCco o Codigo saiu .Width = 80 / .MaxLength = 80 e a Descricao
    # .Width = 220 / .MaxLength = 220, quando as duas colunas sao char(30):
    # o usuario digita mais do que cabe e o SQL Server recusa o INSERT com
    # "String or binary data would be truncated".
    #
    # WARNING-only de proposito: o .prg nao diz com seguranca a qual coluna do
    # schema cada TextBox corresponde, entao o numero certo exige leitura humana
    # (docs\schema.sql, que eh UTF-16 - ler com Get-Content -Raw).
    #
    # Piso de 20 para nao acusar coincidencia legitima (.Width = 3 com
    # .MaxLength = 3 em campo de empresa, por exemplo).
    param([string[]]$Linhas, [string]$Arquivo = "")

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $m = [regex]::Match($Linhas[$i], '^\s*\.MaxLength\s*=\s*(\d+)\s*(&&.*)?$')
        if (-not $m.Success) { continue }
        $valor = [int]$m.Groups[1].Value
        if ($valor -lt 20) { continue }

        # procura .Width no mesmo bloco WITH (para tras e para frente ate a borda)
        $achou = -1
        foreach ($dir in @(-1, 1)) {
            for ($d = 1; $d -le 20; $d++) {
                $j = $i + ($d * $dir)
                if ($j -lt 0 -or $j -ge $Linhas.Count) { break }
                if ($Linhas[$j] -match '^\s*(WITH\s|ENDWITH\s*$)') { break }
                $mw = [regex]::Match($Linhas[$j], '^\s*\.Width\s*=\s*(\d+)\s*(&&.*)?$')
                if ($mw.Success) {
                    if ([int]$mw.Groups[1].Value -eq $valor) { $achou = $j + 1 }
                    break
                }
            }
            if ($achou -ge 0) { break }
        }
        if ($achou -lt 0) { continue }

        Add-Correcao -Tipo "WARN-199-MAXLENGTH-IGUAL-AO-WIDTH" -Linha ($i + 1) `
            -Original (".MaxLength = $valor com .Width = $valor (linha $achou)") `
            -Corrigido "(REVISAR MANUAL - usar a largura da coluna em docs\schema.sql)" `
            -Descricao ("Pattern #199: MaxLength igual ao Width eh a assinatura do migrador ter copiado a " +
                "largura em PIXEL para o limite em CARACTERE. O usuario digita mais do que cabe na coluna e o " +
                "SQL Server recusa o INSERT com 'String or binary data would be truncated' - a tela simplesmente " +
                "nao grava. Conferir a coluna em docs\schema.sql (UTF-16: ler com Get-Content -Raw) e usar a " +
                "largura real no MaxLength E no LEFT() do INSERT/UPDATE do BO. Origem: Erro158 (2026-09-10, " +
                "FormCco: .MaxLength 80 e 220 para colunas char(30)).")
        Write-Host "[Pattern #199 WARN] Linha $($i + 1): MaxLength = $valor igual ao Width" -ForegroundColor Yellow
    }

    return $Linhas
}

function Corrigir-LabelAlignmentSobreControle {
    # Pattern #202 (Erro160, 2026-09-16, FormCES) - AUTO-FIX com guard do legado.
    #
    # A classe "say" do Framework legado eh AutoSize = .T. / Alignment = 0: o
    # label tem a largura EXATA do texto e desenha da esquerda para a direita.
    # Por isso os Say do SCX declaram so Caption/Left/Top - nunca Width, nunca
    # Alignment - e os Left vem escalonados pelo tamanho de cada texto, de modo
    # que todos terminem alguns pixels antes do campo de entrada.
    #
    # O migrador nao sabe disso e inventa um par de propriedades:
    #     .Width     = 60
    #     .Alignment = 1      && direita
    # Com a caixa inventada, o texto passa a ser encostado na BORDA DIREITA da
    # caixa, que fica DENTRO do TextBox. Como os labels sao criados ANTES dos
    # controles, o TextBox desenha por cima e come o fim da legenda: no FormCES
    # "Codigo :" virou "Codi" e "Grupo :" virou "Gru".
    #
    # ATENCAO - o legado USA Alignment = 1 legitimamente (884 labels nos dumps).
    # Por isso a mutacao so acontece quando o dump do legado CONFIRMA que o Say
    # correspondente nao declara nem Width nem Alignment. Sem TaskDir, ou com o
    # legado declarando um dos dois, o pattern so emite WARNING: ali a
    # divergencia costuma estar no Left/Width (outro bug), nao no alinhamento.
    #
    # Sweep 2026-09-16 (Erro160): 27 sites em 12 forms confirmados pelo legado
    # (FormDES 8, FormFBI 3, FormCOC 3, FormAli 3, FormReg 2, FormMPL 2 e
    # FormCCJ/FormCeg/FormCor/FormCtg/FormENR/Formrst 1 cada) + 4 no FormCES.
    # Outros 22 candidatos ficaram em WARNING porque o legado declara Width.
    param(
        [string[]]$Linhas,
        [string]$Arquivo = "",
        [string]$TaskDir = ""
    )

    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    if ((Split-Path $Arquivo -Leaf) -notmatch '^(?i)Form.*\.prg$') { return $Linhas }

    $entrada = @('TextBox','ComboBox','EditBox','Spinner','CheckBox','OptionGroup')

    # ---- parse dos controles do arquivo migrado -------------------------------
    $ctrls = @{}; $ordem = @(); $alvo = $null
    for ($n = 0; $n -lt $Linhas.Count; $n++) {
        $l = $Linhas[$n]
        if ($l -match '^\s*\*') { continue }
        if ($l -match '^\s*([A-Za-z0-9_\.\(\)]+)\.AddObject\s*\(\s*"([^"]+)"\s*,\s*"([^"]+)"') {
            $path = $matches[1] + '.' + $matches[2]
            if (-not $ctrls.ContainsKey($path)) {
                $ctrls[$path] = @{ Pai = $matches[1]; Nome = $matches[2]; Classe = $matches[3]; Linha = $n; Props = @{}; PropLn = @{} }
                $ordem += $path
            }
            continue
        }
        if ($l -match '^\s*WITH\s+([A-Za-z0-9_\.\(\)]+)\s*$') { $alvo = $matches[1]; continue }
        if ($l -match '^\s*ENDWITH')                          { $alvo = $null;       continue }
        if ($alvo -and $l -match '^\s*\.([A-Za-z]+)\s*=\s*(.+?)\s*(&&.*)?$') {
            if ($ctrls.ContainsKey($alvo)) { $ctrls[$alvo].Props[$matches[1]] = $matches[2]; $ctrls[$alvo].PropLn[$matches[1]] = $n }
            continue
        }
        if ($l -match '^\s*([A-Za-z0-9_\.\(\)]+\.[A-Za-z0-9_]+)\.([A-Za-z]+)\s*=\s*(.+?)\s*(&&.*)?$') {
            if ($ctrls.ContainsKey($matches[1])) { $ctrls[$matches[1]].Props[$matches[2]] = $matches[3]; $ctrls[$matches[1]].PropLn[$matches[2]] = $n }
        }
    }
    if ($ordem.Count -eq 0) { return $Linhas }

    # O sweep retroativo (CorrigirTodosFormularios.ps1) nao passa TaskDir; sem o
    # dump o pattern so avisaria. Entao, quando ele falta, descobrimos a task
    # pelo analise.json (form.formClass). O mapa eh montado uma vez por sessao.
    if ([string]::IsNullOrEmpty($TaskDir)) {
        $TaskDir = Get-TaskDirDoForm -Arquivo $Arquivo
    }

    # ---- blocos do dump legado (so se houver task) -----------------------------
    $legado = @{}
    if (-not [string]::IsNullOrEmpty($TaskDir) -and (Test-Path $TaskDir)) {
        $dump = Get-ChildItem $TaskDir -Filter '*_form_codigo_fonte.txt' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($dump) {
            $cur = $null
            foreach ($l in (Get-Content -LiteralPath $dump.FullName)) {
                if ($l -match '^\* PROPRIEDADES DE:') { $cur = @{}; continue }
                if ($null -eq $cur) { continue }
                if ($l -match '^\s{2}([A-Za-z]+)\s*=\s*(.+?)\s*$') { $cur[$matches[1]] = $matches[2] }
                if ($l -match '^\s{2}Name\s*=\s*"([^"]+)"') {
                    $k = ConvertTo-ChaveCaption (ConvertTo-TextoCaption ($cur['Caption']))
                    if (-not [string]::IsNullOrEmpty($k) -and -not $legado.ContainsKey($k)) { $legado[$k] = $cur.Clone() }
                    $cur = $null
                }
            }
        }
    }

    # ---- medicao do texto (para nao clipar ao passar a desenhar da esquerda) ---
    $medir = $true
    try { Add-Type -AssemblyName System.Drawing -ErrorAction Stop } catch { $medir = $false }

    $lista = [System.Collections.ArrayList]@($Linhas)

    foreach ($p in $ordem) {
        $c = $ctrls[$p]
        if ($c.Classe -ne 'Label') { continue }
        if ($c.Props['Alignment'] -ne '1') { continue }
        $ll = ConvertTo-InteiroOuNulo $c.Props['Left']
        $lw = ConvertTo-InteiroOuNulo $c.Props['Width']
        $lt = ConvertTo-InteiroOuNulo $c.Props['Top']
        if ($null -eq $ll -or $null -eq $lw -or $null -eq $lt) { continue }
        $lh = ConvertTo-InteiroOuNulo $c.Props['Height']
        if ($null -eq $lh) { $lh = 17 }

        # controle de entrada a direita cujo espaco o texto invade
        $vit = $null
        foreach ($q in $ordem) {
            $d = $ctrls[$q]
            if ($d.Pai -ne $c.Pai) { continue }
            if ($entrada -notcontains $d.Classe) { continue }
            $dl = ConvertTo-InteiroOuNulo $d.Props['Left']
            $dt = ConvertTo-InteiroOuNulo $d.Props['Top']
            if ($null -eq $dl -or $null -eq $dt) { continue }
            $dh = ConvertTo-InteiroOuNulo $d.Props['Height']
            if ($null -eq $dh) { $dh = 23 }
            if ($dl -le $ll) { continue }
            if (($ll + $lw) -le $dl) { continue }
            if (($lt + $lh) -le $dt -or ($dt + $dh) -le $lt) { continue }
            $vit = $d
            break
        }
        if ($null -eq $vit) { continue }

        $cap  = ConvertTo-TextoCaption $c.Props['Caption']
        $lnAl = $c.PropLn['Alignment']
        $vitL = ConvertTo-InteiroOuNulo $vit.Props['Left']

        $say = $null
        if ($legado.Count -gt 0 -and -not [string]::IsNullOrEmpty($cap)) { $say = $legado[(ConvertTo-ChaveCaption $cap)] }

        if ($null -eq $say) {
            Write-Host "[Pattern #202 WARN] $($c.Nome) (linha $($lnAl + 1)): Alignment = 1 + Width = $lw empurra '$cap' para dentro de $($vit.Nome) (Left = $vitL); Say do legado nao localizado" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-201-LABEL-ALIGNMENT-SOBRE-CONTROLE" -Linha ($lnAl + 1) `
                -Original ".Alignment = 1 / .Width = $lw em $($c.Nome)" -Corrigido "(nao mutado - legado nao conferido)" `
                -Descricao ("Pattern #202 WARNING: o label '$cap' tem Alignment = 1 com Width = $lw, o que encosta o texto na " +
                    "borda direita da caixa - e essa borda cai DENTRO de $($vit.Nome) (Left = $vitL). Como o label eh criado " +
                    "antes, o controle desenha por cima e corta o fim da legenda. NAO foi mutado porque o Say correspondente " +
                    "nao foi encontrado no dump do legado (TaskDir ausente ou Caption divergente). Conferir em " +
                    "tasks\<task>\*_form_codigo_fonte.txt: se o Say NAO declara Width nem Alignment, ele eh da classe 'say' " +
                    "(AutoSize = .T., Alignment = 0) e o conserto eh .Alignment = 0; se declara, o right-align eh legitimo e " +
                    "a divergencia esta no Left/Width. Origem: Erro160 (2026-09-16, FormCES).")
            continue
        }

        if ($say.ContainsKey('Width') -or $say.ContainsKey('Alignment')) {
            Write-Host "[Pattern #202] $($c.Nome): legado declara Width/Alignment - right-align legitimo, nao tocado (conferir Left/Width)" -ForegroundColor DarkGray
            continue
        }

        # legado = say puro (AutoSize / esquerda) -> AUTO-FIX
        $ind = ''
        if ($lista[$lnAl] -match '^(\s*)') { $ind = $matches[1] }
        $lista[$lnAl] = $ind + '.Alignment = 0    && legado: say com AutoSize=.T. e Alignment=0 (esquerda)'

        # Com o texto voltando a desenhar da esquerda, a caixa precisa cabe-lo.
        # So ALARGA, e so quando o label eh criado ANTES do controle - senao a
        # caixa transparente ficaria por cima e bloquearia o clique no campo.
        $obsW = ''
        if ($medir -and $c.PropLn.ContainsKey('Width') -and $c.Linha -lt $vit.Linha) {
            try {
                $fn = 'Tahoma'
                if ($c.Props['FontName'] -match '"([^"]+)"') { $fn = $matches[1] }
                $fs = ConvertTo-InteiroOuNulo $c.Props['FontSize']
                if ($null -eq $fs) { $fs = 8 }
                $st = [System.Drawing.FontStyle]::Regular
                if ($c.Props['FontBold'] -match '\.T\.') { $st = [System.Drawing.FontStyle]::Bold }
                $fo  = New-Object System.Drawing.Font($fn, [float]$fs, $st, [System.Drawing.GraphicsUnit]::Point)
                $bmp = New-Object System.Drawing.Bitmap 1, 1
                $g   = [System.Drawing.Graphics]::FromImage($bmp)
                $tw  = [math]::Ceiling($g.MeasureString($cap, $fo).Width)
                $g.Dispose(); $bmp.Dispose(); $fo.Dispose()
                if ($lw -lt $tw + 10) {
                    $lnW  = $c.PropLn['Width']
                    $indW = ''
                    if ($lista[$lnW] -match '^(\s*)') { $indW = $matches[1] }
                    $lista[$lnW] = $indW + ".Width     = $($tw + 10)    && texto mede ~$($tw)px"
                    $obsW = " + Width $lw -> $($tw + 10)"
                }
            } catch { }
        }

        Add-Correcao -Tipo "LABEL_ALIGNMENT_SOBRE_CONTROLE" -Linha ($lnAl + 1) `
            -Original ".Alignment = 1 em $($c.Nome) ('$cap')" -Corrigido ".Alignment = 0$obsW" `
            -Descricao ("Pattern #202: a classe 'say' do Framework legado eh AutoSize = .T. / Alignment = 0 - o label tem a " +
                "largura exata do texto e desenha da esquerda. Por isso o Say do SCX so declara Caption/Left/Top, e os Left " +
                "vem escalonados pelo tamanho de cada texto para que todos terminem pouco antes do campo. O migrador inventou " +
                ".Width = $lw + .Alignment = 1, o que encosta o texto na borda direita da caixa - e essa borda cai DENTRO de " +
                "$($vit.Nome) (Left = $vitL). Como o label eh criado ANTES do controle, o controle desenha por cima e corta o " +
                "fim da legenda ('Codigo :' virou 'Codi' no FormCES). Confirmado contra o dump: o Say correspondente nao " +
                "declara Width nem Alignment. Origem: Erro160 (2026-09-16, FormCES 'Cadastro de Classificacao de Estoque'; " +
                "o sweep pegou 27 sites em 12 forms).")
        Write-Host "[Pattern #202] $($c.Nome) Alignment 1 -> 0$obsW (linha $($lnAl + 1))" -ForegroundColor Green
    }

    return $lista.ToArray()
}

function Corrigir-FormatMultipleChoicePerdido {
    # Pattern #203 (Erro161, 2026-09-17, Formcfi) - AUTO-FIX com guard do legado.
    #
    # O VFP9 tem um modo de TextBox chamado "multiple choice": Format contendo
    # a letra M faz o InputMask deixar de ser uma mascara de digitacao e passar
    # a ser uma LISTA de valores validos separados por virgula. O controle so
    # aceita os itens da lista; qualquer outro valor eh coagido para o PRIMEIRO
    # item (ou para branco, quando a lista tem um item vazio).
    #
    #     Format = "KM"  InputMask = ",T,S,I,N,F"   -> so branco/T/S/I/N/F
    #
    # O migrador nao reconhece esse par: copia o Format trocando o M por "!"
    # (que so forca maiuscula) e DESCARTA o InputMask - ou omite os dois. O
    # resultado compila limpo e o campo passa a aceitar QUALQUER caractere. No
    # Formcfi o campo "Tipo", rotulado "(T / S / I / N / F)", aceitava "A".
    #
    # Medido no VFP9 (2026-09-17), com Format = "M" + InputMask = ",T,S,I,N,F":
    #   [T][S][I][N][F] -> aceitos     [A][X][9][t][s] -> viram branco
    # Com lista SEM item vazio ("S,N"), o branco eh coagido para o 1o item:
    #   .Value = "" passa a valer "S". Eh o comportamento do legado tambem.
    #
    # A mutacao so acontece com o dump do legado CONFIRMANDO o par Format/
    # InputMask do controle correspondente - os valores sao TRANSCRITOS dele,
    # nunca inventados (a lista eh regra de negocio: "A,B" e "0,1" aparecem
    # tanto quanto "S,N"). Sem dump, ou sem casar o controle, so WARNING.
    #
    # Casamento migrado <-> legado: nome normalizado (remove txt_4c_/cbo_4c_/
    # Get_/get_, underscores e caixa) + conferencia de Left ou Width. Nos 8
    # sites conhecidos o nome casou 100%: txt_4c_Tpicm<->Get_tpicm,
    # txt_4c__indicas<->get_indicas, txt_4c_Etiqprod<->Get_etiqprod, etc.
    #
    # Sweep 2026-09-17 (Erro161): 8 sites em 2 forms - Formcfi 1 (",T,S,I,N,F")
    # e Formemp 7 ("S,N" x4, "S,N, ", "A,B", "0,1"). FormCargo ja estava certo
    # (12 sites, corrigidos no Erro137).
    param(
        [string[]]$Linhas,
        [string]$Arquivo = "",
        [string]$TaskDir = ""
    )

    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    if ((Split-Path $Arquivo -Leaf) -notmatch '^(?i)Form.*\.prg$') { return $Linhas }

    # ---- parse dos controles do arquivo migrado -------------------------------
    $ctrls = @{}; $ordem = @(); $alvo = $null
    for ($n = 0; $n -lt $Linhas.Count; $n++) {
        $l = $Linhas[$n]
        if ($l -match '^\s*\*') { continue }
        if ($l -match '^\s*([A-Za-z0-9_\.\(\)]+)\.AddObject\s*\(\s*"([^"]+)"\s*,\s*"([^"]+)"') {
            $path = $matches[1] + '.' + $matches[2]
            if (-not $ctrls.ContainsKey($path)) {
                $ctrls[$path] = @{ Nome = $matches[2]; Classe = $matches[3]; Linha = $n; Props = @{}; PropLn = @{} }
                $ordem += $path
            }
            continue
        }
        if ($l -match '^\s*WITH\s+([A-Za-z0-9_\.\(\)]+)\s*$') { $alvo = $matches[1]; continue }
        if ($l -match '^\s*ENDWITH')                          { $alvo = $null;       continue }
        if ($alvo -and $l -match '^\s*\.([A-Za-z]+)\s*=\s*(.+?)\s*(&&.*)?$') {
            if ($ctrls.ContainsKey($alvo)) { $ctrls[$alvo].Props[$matches[1]] = $matches[2]; $ctrls[$alvo].PropLn[$matches[1]] = $n }
        }
    }
    if ($ordem.Count -eq 0) { return $Linhas }

    # So vale a pena ler o dump se existe candidato.
    #
    # O criterio eh a AUSENCIA do M no Format - nunca a ausencia do InputMask.
    # O bug tem duas formas, e a segunda passou batido no 1o sweep:
    #   (a) Formcfi: Format virou "K!" e o InputMask sumiu.
    #   (b) FormMoe: o InputMask ("N,S,A,P") ficou e o Format = "M" eh que sumiu.
    # A (b) eh igualmente quebrada - medido no VFP9 em 2026-09-17: sem o M no
    # Format o InputMask NAO restringe nada, 'X' e '9' entram do mesmo jeito.
    # Filtrar por "ja tem InputMask" descartava exatamente esse caso.
    $candidatos = @()
    foreach ($p in $ordem) {
        $c = $ctrls[$p]
        if ($c.Classe -ne 'TextBox' -and $c.Classe -ne 'ComboBox') { continue }
        if ($c.Props['Format'] -match '(?i)^"[^"]*M[^"]*"$') { continue }   # idempotencia real
        $candidatos += $p
    }
    if ($candidatos.Count -eq 0) { return $Linhas }

    if ([string]::IsNullOrEmpty($TaskDir)) { $TaskDir = Get-TaskDirDoForm -Arquivo $Arquivo }

    # ---- blocos do dump legado ------------------------------------------------
    # DOIS indices, porque o nome sozinho nao basta: o legado chama controles de
    # "Get1"/"Get2" (que nao normalizam para nada) e usa sufixos que o migrado
    # nao repete (get_congv <-> txt_4c_Congvs). A COLUNA do ControlSource eh a
    # chave boa - o migrador batiza o controle pela coluna: crSigCdOpt.fazcontas
    # <-> txt_4c_FazContas, crSigCdOpt.HistClis <-> txt_4c_HistClis.
    $legado   = @{}   # por nome normalizado
    $legadoCS = @{}   # pela coluna do ControlSource
    $mcLegado = @()   # todo controle multiple-choice do legado (para o WARNING final)
    if (-not [string]::IsNullOrEmpty($TaskDir) -and (Test-Path $TaskDir)) {
        $dump = Get-ChildItem $TaskDir -Filter '*_form_codigo_fonte.txt' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($dump) {
            $cur = $null
            foreach ($l in (Get-Content -LiteralPath $dump.FullName)) {
                if ($l -match '^\* PROPRIEDADES DE:') { $cur = @{}; continue }
                if ($null -eq $cur) { continue }
                if ($l -match '^\s{2}Name\s*=\s*"([^"]+)"') {
                    $cur['__Name'] = $matches[1]
                    $k = ConvertTo-ChaveControleM $matches[1]
                    if (-not [string]::IsNullOrEmpty($k) -and -not $legado.ContainsKey($k)) { $legado[$k] = $cur }
                    if ($cur['ControlSource'] -match '(?i)^"[^".]*\.([A-Za-z0-9_]+)"$') {
                        $kc = ($matches[1] -replace '[^A-Za-z0-9]', '').ToLowerInvariant()
                        if (-not [string]::IsNullOrEmpty($kc) -and -not $legadoCS.ContainsKey($kc)) { $legadoCS[$kc] = $cur }
                    }
                    if ($cur['Format'] -match '(?i)^"[^"]*M[^"]*"$' -and $cur['InputMask'] -match '^".*,.*"$') { $mcLegado += $cur }
                    $cur = $null
                    continue
                }
                if ($l -match '^\s{2}([A-Za-z]+)\s*=\s*(.+?)\s*$') { $cur[$matches[1]] = $matches[2] }
            }
        }
    }

    $insercoes = @()
    $casados   = @{}

    foreach ($p in $candidatos) {
        $c   = $ctrls[$p]
        $key = ConvertTo-ChaveControleM $c.Nome
        $leg = $null
        if (-not [string]::IsNullOrEmpty($key)) {
            # ControlSource primeiro: eh a chave que o migrador realmente seguiu.
            #
            # Tambem com/sem o "s" FINAL: as colunas Fortyus terminam em "s"
            # (empinds, emiinds, devolvidos, valpend2s) e o migrador batiza o
            # controle com o nome SEM ele (txt_4c_EmpInd, txt_4c_Devolvido).
            # Sem essa tentativa, 4 sites do FormOpt ficam de fora.
            $chaves = @($key)
            if ($key -match 's$') { $chaves += $key.Substring(0, $key.Length - 1) } else { $chaves += ($key + 's') }
            foreach ($k in $chaves) {
                if ($legadoCS.ContainsKey($k)) { $leg = $legadoCS[$k]; break }
                if ($legado.ContainsKey($k))   { $leg = $legado[$k];   break }
            }
        }

        # o legado tem de declarar o par multiple-choice; senao nao eh caso deste pattern
        if ($null -eq $leg) { continue }
        if ($leg['Format'] -notmatch '(?i)^"[^"]*M[^"]*"$') { continue }
        $mskLeg = $leg['InputMask']
        if ([string]::IsNullOrEmpty($mskLeg) -or $mskLeg -eq '""') { continue }
        if ($mskLeg -notmatch ',') { continue }
        $casados[$leg['__Name']] = $true

        $fmtLeg = $leg['Format']
        $lnRef  = $c.Linha + 1

        # conferencia geometrica: Left OU Width tem de bater com o legado
        $okGeo = $false
        foreach ($g in @('Left','Width')) {
            $a = ConvertTo-InteiroOuNulo $c.Props[$g]
            $b = ConvertTo-InteiroOuNulo $leg[$g]
            if ($null -ne $a -and $null -ne $b -and $a -eq $b) { $okGeo = $true }
        }
        if (-not $okGeo) {
            Write-Host "[Pattern #203 WARN] $($c.Nome) (linha $lnRef): legado tem Format=$fmtLeg InputMask=$mskLeg mas Left/Width nao conferem" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-203-FORMAT-MULTIPLE-CHOICE-PERDIDO" -Linha $lnRef -Original "$($c.Nome) sem InputMask" -Corrigido "(nao mutado - geometria divergente)" -Descricao ("Pattern #203 WARNING: o controle do legado com nome equivalente declara Format = $fmtLeg " + "(multiple choice) + InputMask = $mskLeg, mas nem Left nem Width batem com o migrado - o casamento " + "pode ser de outro controle. Conferir a mao em tasks\<task>\*_form_codigo_fonte.txt e transcrever o " + "par Format/InputMask LITERALMENTE. Origem: Erro161 (2026-09-17, Formcfi).")
            continue
        }

        # ---- AUTO-FIX: transcreve o par do legado --------------------------------
        $ind = '            '
        if ($Linhas[$c.Linha] -match '^(\s*)') { $ind = $matches[1] + '    ' }

        if ($c.PropLn.ContainsKey('Format')) {
            # ha um Format errado (tipico: "K!") - substitui e injeta o InputMask
            # junto. Se o migrado JA tinha uma linha de InputMask, ela eh apagada
            # (Novas vazio) para nao ficar duplicada.
            $lnF = $c.PropLn['Format']
            if ($Linhas[$lnF] -match '^(\s*)') { $ind = $matches[1] }
            $insercoes += @{ Linha = $lnF; Substitui = $true; Novas = @("$ind.Format    = $fmtLeg", "$ind.InputMask = $mskLeg"); Ctrl = $c; FmtAnt = $c.Props['Format']; Fmt = $fmtLeg; Msk = $mskLeg; LnRef = ($lnF + 1) }
            if ($c.PropLn.ContainsKey('InputMask') -and $c.PropLn['InputMask'] -ne $lnF) {
                $insercoes += @{ Linha = $c.PropLn['InputMask']; Substitui = $true; Novas = @(); Silencioso = $true }
            }
        } elseif ($c.PropLn.ContainsKey('InputMask')) {
            # Forma (b): o InputMask sobreviveu e o Format = "M" eh que sumiu
            # (FormMoe). Substitui a linha do InputMask pelo PAR completo - sem
            # o M no Format a lista nao restringe nada.
            $lnM = $c.PropLn['InputMask']
            if ($Linhas[$lnM] -match '^(\s*)') { $ind = $matches[1] }
            $insercoes += @{ Linha = $lnM; Substitui = $true; Novas = @("$ind.Format    = $fmtLeg", "$ind.InputMask = $mskLeg"); Ctrl = $c; FmtAnt = '(ausente, InputMask sem Format M)'; Fmt = $fmtLeg; Msk = $mskLeg; LnRef = ($lnM + 1) }
        } else {
            # nenhum Format - injeta o par depois da ancora (MaxLength > Height > Width).
            # Guard da meta-regra de Erro69/70: property multi-linha (continuacao
            # VFP9 com `;`) nao serve de ancora - injetar logo apos a 1a linha
            # partiria a expressao ao meio. Os tres candidatos sao numericos e na
            # pratica nunca continuam, mas a checagem custa nada.
            $anc = $null
            foreach ($a in @('MaxLength','Height','Width')) {
                if (-not $c.PropLn.ContainsKey($a)) { continue }
                if ($Linhas[$c.PropLn[$a]] -match ';\s*(&&.*)?$') { continue }
                $anc = $c.PropLn[$a]; break
            }
            if ($null -eq $anc) { continue }
            if ($Linhas[$anc] -match '^(\s*)') { $ind = $matches[1] }
            $insercoes += @{ Linha = $anc; Substitui = $false; Novas = @("$ind.Format    = $fmtLeg", "$ind.InputMask = $mskLeg"); Ctrl = $c; FmtAnt = '(ausente)'; Fmt = $fmtLeg; Msk = $mskLeg; LnRef = ($anc + 1) }
        }
    }

    # Controle multiple-choice do legado que nao casou com NENHUM controle do
    # migrado nao pode sumir em silencio: ou o migrador nao portou o campo, ou
    # portou com nome que nao deriva nem do Name nem da coluna. Os dois casos
    # sao trabalho manual - mas so ficam visiveis se o pattern reclamar.
    #
    # Casar contra TODOS os controles do form, nao so os candidatos: quem JA
    # tem Format = "M" saiu da lista de candidatos e, sem isto, seria acusado
    # de "sem par" a cada sweep - 14 WARNINGs falsos so no FormOpt ja corrigido.
    # WARNING que dispara em form correto vira ruido e deixa de ser lido.
    $chavesMigradas = @{}
    foreach ($p in $ordem) {
        $cc = $ctrls[$p]
        if ($cc.Classe -ne 'TextBox' -and $cc.Classe -ne 'ComboBox') { continue }
        $k = ConvertTo-ChaveControleM $cc.Nome
        if ([string]::IsNullOrEmpty($k)) { continue }
        $chavesMigradas[$k] = $true
        if ($k -match 's$') { $chavesMigradas[$k.Substring(0, $k.Length - 1)] = $true } else { $chavesMigradas[$k + 's'] = $true }
    }

    foreach ($leg in $mcLegado) {
        if ($casados.ContainsKey($leg['__Name'])) { continue }
        $achou = $false
        foreach ($src in @($leg['__Name'], $(if ($leg['ControlSource'] -match '(?i)^"[^".]*\.([A-Za-z0-9_]+)"$') { $matches[1] } else { '' }))) {
            if ([string]::IsNullOrEmpty($src)) { continue }
            $k = ConvertTo-ChaveControleM $src
            if ([string]::IsNullOrEmpty($k)) { continue }
            if ($chavesMigradas.ContainsKey($k)) { $achou = $true; break }
            if ($k -match 's$' -and $chavesMigradas.ContainsKey($k.Substring(0, $k.Length - 1))) { $achou = $true; break }
        }
        if ($achou) { continue }
        $cs = $leg['ControlSource']
        if ([string]::IsNullOrEmpty($cs)) { $cs = '(sem ControlSource)' }
        Write-Host "[Pattern #203 WARN] legado $($leg['__Name']) tem Format=$($leg['Format']) InputMask=$($leg['InputMask']) e nao casou com controle do migrado ($cs)" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-203-MULTIPLE-CHOICE-SEM-PAR-NO-MIGRADO" -Linha 0 -Original "legado $($leg['__Name']) ($cs)" -Corrigido "(nao mutado - sem par no migrado)" -Descricao ("Pattern #203 WARNING: o controle $($leg['__Name']) do SCX legado declara Format = $($leg['Format']) " + "(multiple choice) + InputMask = $($leg['InputMask']), mas nenhum controle do form migrado casou com ele - nem pelo " + "nome normalizado nem pela coluna do ControlSource ($cs). Ou o campo nao foi portado (violacao da REGRA " + "FUNDAMENTAL: paridade funcional 100%), ou foi portado com um nome que nao deriva de nenhum dos dois. " + "Conferir a mao e transcrever o par Format/InputMask LITERALMENTE. Origem: Erro161 (2026-09-17).")
    }

    if ($insercoes.Count -eq 0) { return $Linhas }

    # Reconstroi o arquivo numa passada UNICA, indexando as insercoes por linha.
    #
    # NAO usar aritmetica de indice com Sort-Object: `$insercoes | Sort-Object
    # -Property Linha -Descending` NAO ordena um array de hashtables no PS 5.1
    # (a chave nao eh vista como property pelo comparador), entao as insercoes
    # saiam em ordem CRESCENTE com indices ja obsoletos e cada uma empurrava as
    # seguintes 2 linhas para cima - no Formopt 6 dos 14 pares caiam FORA do
    # WITH, logo antes do AddObject do controle. Com um mapa linha -> conteudo
    # e uma passada para frente o problema nao existe.
    $porLinha = @{}
    foreach ($ins in $insercoes) { $porLinha[[int]$ins.Linha] = $ins }

    $lista = New-Object System.Collections.Generic.List[string]
    for ($n = 0; $n -lt $Linhas.Count; $n++) {
        if (-not $porLinha.ContainsKey($n)) { $lista.Add($Linhas[$n]); continue }
        $ins = $porLinha[$n]
        if (-not $ins.Substitui) { $lista.Add($Linhas[$n]) }   # mantem a ancora; substitui descarta o Format errado
        foreach ($nova in $ins.Novas) { $lista.Add($nova) }
    }

    foreach ($ins in $insercoes) {
        if ($ins.Silencioso) { continue }   # entrada so para apagar o InputMask antigo
        $c = $ins.Ctrl
        Add-Correcao -Tipo "FORMAT_MULTIPLE_CHOICE_PERDIDO" -Linha $ins.LnRef -Original "$($c.Nome): .Format = $($ins.FmtAnt)" -Corrigido ".Format = $($ins.Fmt) + .InputMask = $($ins.Msk)" -Descricao ("Pattern #203: Format contendo M eh o modo 'multiple choice' do VFP9 - o InputMask deixa de ser " + "mascara de digitacao e passa a ser a LISTA de valores validos separados por virgula; o controle recusa " + "qualquer outro valor. O migrador trocou o M por '!' (que so forca maiuscula) ou omitiu o Format, e " + "DESCARTOU o InputMask - o .prg compila limpo e o campo passa a aceitar QUALQUER caractere (no Formcfi o " + "campo 'Tipo', rotulado '(T / S / I / N / F)', aceitava 'A'). O par foi TRANSCRITO do dump do legado, nunca " + "inventado: a lista eh regra de negocio ('A,B' e '0,1' aparecem tanto quanto 'S,N'). Atencao: lista SEM item " + "vazio coage o branco para o 1o item - eh o comportamento do legado. Origem: Erro161 (2026-09-17, Formcfi; " + "o sweep pegou 8 sites em 2 forms).")
        Write-Host "[Pattern #203] $($c.Nome): Format $($ins.FmtAnt) -> $($ins.Fmt) + InputMask = $($ins.Msk) (linha $($ins.LnRef))" -ForegroundColor Green
    }

    return $lista.ToArray()
}

function ConvertTo-ChaveControleM {
    # Normaliza o nome de um controle para casar migrado <-> legado.
    # txt_4c_Tpicm / Get_tpicm -> "tpicm" ; txt_4c__indicas / get_indicas -> "indicas"
    param([string]$Nome)
    if ([string]::IsNullOrEmpty($Nome)) { return "" }
    $n = $Nome -replace '^(?i)(txt|cbo|cmb|edt|spn)_4c_', ''
    $n = $n -replace '^(?i)(get|txt|cbo|cmb)_*', ''
    $n = $n -replace '[^A-Za-z0-9]', ''
    return $n.ToLowerInvariant()
}

function Corrigir-PictureArquivoInexistente {
    # Pattern #204 (Erro162, 2026-09-17, FormCliente) - AUTO-FIX com guard do legado.
    #
    # O VFP9 aceita `.Picture`/`.Icon`/`.DisabledPicture` apontando para arquivo
    # que NAO EXISTE: nao ha erro de compilacao, nao ha erro de runtime, o
    # controle so nao desenha imagem nenhuma. Medido em 2026-09-17: atribuir
    # "cadastro_visualizar_26.jpg" (inexistente) a um CommandButton nao levanta
    # excecao e a property fica com o caminho quebrado. O usuario ve um botao
    # so com texto no meio de outros cinco com icone - e nada no log.
    #
    # O migrador inventa o nome do arquivo a partir da acao ("cadastro_incluir",
    # "geral_imprimir_32", "relatorio_visualizar_60") em vez de transcrever o
    # que o SCX legado declara, e a grafia real costuma diferir: o inventario
    # tem "cadastro_vizualizar_60.jpg" (com Z, typo do proprio arquivo) e so
    # nos tamanhos que existem de fato (o sufixo _26/_60 NAO corresponde ao
    # tamanho real - todos os icones sao 32x32).
    #
    # DE ONDE VEM O ALVO, em ordem:
    #   1. DUMP DO LEGADO (tasks\<task>\*_form_codigo_fonte.txt), casando o
    #      controle por Caption e depois por Name. Isto PREVALECE - o palpite
    #      semantico erra: no FormBAL o botao "Fecha" usa cadastro_salvar_60
    #      (fechar a contagem = gravar), e no FormSigPrGlp "Disponiveis" usa
    #      geral_palete_60, nao uma lupa. No sweep do Erro162, 4 de 6 sites do
    #      FormSigPrGlp teriam recebido icone errado pelo criterio semantico.
    #   2. MESMA ACAO, OUTRO TAMANHO: "cadastro_cancelar_26" -> o
    #      "cadastro_cancelar_60" que existe. Trocar so o sufixo eh a mudanca
    #      minima e nao assume nada sobre a intencao.
    #   3. Sem nenhum dos dois: WARNING. O pattern NUNCA escolhe icone por
    #      semelhanca semantica sozinho.
    #
    # Sweep 2026-09-17 (Erro162): 54 sites em 20 forms.
    param(
        [string[]]$Linhas,
        [string]$Arquivo = "",
        [string]$TaskDir = ""
    )

    if ([string]::IsNullOrEmpty($Arquivo)) { return $Linhas }
    if ((Split-Path $Arquivo -Leaf) -notmatch '^(?i)Form.*\.prg$') { return $Linhas }

    $dirIcones = Join-Path (Get-RaizRepo4c) "vbmp"
    if (-not (Test-Path $dirIcones)) { return $Linhas }

    # inventario real (case-insensitive)
    $existe = @{}
    foreach ($f in (Get-ChildItem $dirIcones -File -ErrorAction SilentlyContinue)) {
        $existe[$f.Name.ToLowerInvariant()] = $f.Name
    }
    if ($existe.Count -eq 0) { return $Linhas }

    # --- sites quebrados -------------------------------------------------------
    $sites = @()
    for ($n = 0; $n -lt $Linhas.Count; $n++) {
        $l = $Linhas[$n]
        if ($l -match '^\s*\*') { continue }
        if ($l -notmatch '(?i)CaminhoIcones') { continue }
        foreach ($m in [regex]::Matches($l, '"([A-Za-z0-9_.\-]+\.(?:jpg|jpeg|bmp|ico|png|gif))"')) {
            $img = $m.Groups[1].Value
            if (-not $existe.ContainsKey($img.ToLowerInvariant())) {
                $sites += @{ Linha = $n; Img = $img }
            }
        }
    }
    if ($sites.Count -eq 0) { return $Linhas }

    # --- Caption/Name do controle de cada site ---------------------------------
    # varre uma vez guardando, para cada linha, o Caption do WITH corrente e o
    # nome do ultimo AddObject.
    $capDaLinha = @{}; $nomeDaLinha = @{}
    $nmAtual = ''; $capAtual = ''; $blocoIni = -1; $linhasBloco = @()
    for ($n = 0; $n -lt $Linhas.Count; $n++) {
        $l = $Linhas[$n]
        if ($l -match 'AddObject\(\s*"([^"]+)"') { $nmAtual = $matches[1] }
        if ($l -match '^\s*WITH\s')  { $capAtual = ''; $linhasBloco = @(); $blocoIni = $n }
        if ($l -match '^\s*\.Caption\s*=\s*(.+?)\s*$') { $capAtual = $matches[1] }
        if ($blocoIni -ge 0) { $linhasBloco += $n }
        if ($l -match '^\s*ENDWITH') {
            foreach ($b in $linhasBloco) { $capDaLinha[$b] = $capAtual; $nomeDaLinha[$b] = $nmAtual }
            $blocoIni = -1; $linhasBloco = @()
        }
        if (-not $capDaLinha.ContainsKey($n)) { $nomeDaLinha[$n] = $nmAtual }
    }

    # Sites que atribuem a VARIAVEL nao passam por WITH nenhum e ficariam sem
    # Caption - era o caso dos 6 do FormSigPrGlp (loc_cImgDisp = ... + depois
    # .Picture = loc_cImgDisp dentro do WITH do botao). Liga a linha da
    # atribuicao ao bloco que consome a variavel, para herdar o Caption dele.
    $varDaLinha = @{}
    for ($n = 0; $n -lt $Linhas.Count; $n++) {
        if ($Linhas[$n] -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*.*(?i)CaminhoIcones') {
            $varDaLinha[$matches[1].ToLowerInvariant()] = $n
        }
    }
    if ($varDaLinha.Count -gt 0) {
        for ($n = 0; $n -lt $Linhas.Count; $n++) {
            if ($Linhas[$n] -match '(?i)^\s*\.(?:Disabled|Down)?Picture\s*=\s*([A-Za-z_][A-Za-z0-9_]*)\s*(&&.*)?$') {
                $v = $matches[1].ToLowerInvariant()
                if ($varDaLinha.ContainsKey($v) -and $capDaLinha.ContainsKey($n)) {
                    $ln = $varDaLinha[$v]
                    if (-not $capDaLinha.ContainsKey($ln) -or [string]::IsNullOrEmpty($capDaLinha[$ln])) {
                        $capDaLinha[$ln]  = $capDaLinha[$n]
                        $nomeDaLinha[$ln] = $nomeDaLinha[$n]
                    }
                }
            }
        }
    }

    if ([string]::IsNullOrEmpty($TaskDir)) { $TaskDir = Get-TaskDirDoForm -Arquivo $Arquivo }

    # --- tabela do legado: Caption/Name -> Picture -----------------------------
    $porCap = @{}; $porNome = @{}
    if (-not [string]::IsNullOrEmpty($TaskDir) -and (Test-Path $TaskDir)) {
        $dump = Get-ChildItem $TaskDir -Filter '*_form_codigo_fonte.txt' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($dump) {
            $cur = $null
            foreach ($l in (Get-Content -LiteralPath $dump.FullName)) {
                if ($l -match '^\* PROPRIEDADES DE:') { $cur = @{}; continue }
                if ($null -eq $cur) { continue }
                if ($l -match '^\s{2}Name\s*=\s*"([^"]+)"') {
                    if ($cur['__pic']) {
                        $kc = ConvertTo-ChaveImagem $cur['Caption']
                        $kn = ConvertTo-ChaveImagem $matches[1]
                        if ($kc -and -not $porCap.ContainsKey($kc))  { $porCap[$kc]  = $cur['__pic'] }
                        if ($kn -and -not $porNome.ContainsKey($kn)) { $porNome[$kn] = $cur['__pic'] }
                    }
                    $cur = $null; continue
                }
                if ($l -match '(?i)Picture\s*=\s*(.+?)\s*$') {
                    $p = ($matches[1] -split '\\')[-1]
                    if ($p -match '(?i)\.(jpg|jpeg|bmp|ico|png|gif)$' -and $p -notmatch '(?i)background') { $cur['__pic'] = $p }
                }
                if ($l -match '^\s{2}Caption\s*=\s*(.+?)\s*$') { $cur['Caption'] = $matches[1] }
            }
        }
    }

    $lista = [System.Collections.ArrayList]@($Linhas)

    foreach ($s in $sites) {
        $n     = $s.Linha
        $img   = $s.Img
        $alvo  = ''
        $fonte = ''

        # 1. legado por Caption, depois por Name (exato e, por fim, por SUFIXO:
        #    cmd_4c_FaseInserir <-> "inserir", cmd_4c_CompoExcluir <-> "excluir",
        #    que eh como o migrador renomeia os botoes de grid)
        $kc = ConvertTo-ChaveImagem $capDaLinha[$n]
        $kn = ConvertTo-ChaveImagem ($nomeDaLinha[$n] -replace '^(?i)(cmd|txt|img|edt|cbo)_4c_', '')
        if     ($kc -and $porCap.ContainsKey($kc))  { $alvo = $porCap[$kc];  $fonte = 'legado/caption' }
        elseif ($kn -and $porNome.ContainsKey($kn)) { $alvo = $porNome[$kn]; $fonte = 'legado/nome' }
        elseif ($kn.Length -ge 5) {
            foreach ($k in $porNome.Keys) {
                if ($k.Length -ge 5 -and ($kn.EndsWith($k) -or $k.EndsWith($kn))) {
                    $alvo = $porNome[$k]; $fonte = 'legado/nome-sufixo'; break
                }
            }
        }

        # 2. mesma acao, outro sufixo de TAMANHO.
        #    Dois guards aprendidos na verificacao do Erro162:
        #    (a) a origem TEM de trazer o sufixo _NN. Sem ele a regra casa
        #        numero que nao eh tamanho - 'icon.ico' virou 'Icon_117.ico'
        #        em 4 forms REPORT.
        #    (b) so vale quando NAO ha tabela do legado para o form. Com dump,
        #        controle nao casado significa que a resposta certa pode estar
        #        la e nao foi achada: chutar tamanho ESCONDE o acerto - no
        #        Formpgr deu geral_boleto_26 onde o legado diz
        #        geral_calculadora_26. Nesse caso eh WARNING, nao palpite.
        $temLegado = ($porCap.Count + $porNome.Count) -gt 0
        if ([string]::IsNullOrEmpty($alvo) -and -not $temLegado -and $img -match '(?i)^(.+)_\d+\.(jpg|jpeg|bmp|ico|png|gif)$') {
            $base = $matches[1]
            foreach ($cand in $existe.Values) {
                if ($cand -match '(?i)^(.+)_\d+\.(jpg|jpeg|bmp|ico|png|gif)$' -and $matches[1] -ieq $base) {
                    $alvo = $cand; $fonte = 'tamanho'; break
                }
            }
        }

        if ($alvo -and -not $existe.ContainsKey($alvo.ToLowerInvariant())) { $alvo = '' }

        if ([string]::IsNullOrEmpty($alvo)) {
            Write-Host "[Pattern #204 WARN] linha $($n + 1): imagem '$img' NAO EXISTE em vbmp e nao foi possivel resolver o substituto" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-204-PICTURE-ARQUIVO-INEXISTENTE" -Linha ($n + 1) -Original ".Picture = `"$img`"" -Corrigido "(nao mutado - substituto desconhecido)" -Descricao ("Pattern #204 WARNING: o arquivo de imagem '$img' nao existe em vbmp\. O VFP9 aceita Picture inexistente " + "SEM erro nenhum - o controle simplesmente nao desenha icone, e nada aparece no log. O substituto nao foi " + "resolvido: o dump do legado nao tem o controle correspondente (por Caption nem por Name) e nao existe " + "arquivo com a mesma acao em outro tamanho. Conferir a mao em tasks\<task>\*_form_codigo_fonte.txt e " + "TRANSCREVER o Picture do controle equivalente - NAO escolher icone por semelhanca semantica: no FormBAL o " + "botao 'Fecha' usa cadastro_salvar_60.jpg (fechar a contagem = gravar). Origem: Erro162 (2026-09-17).")
            continue
        }

        $lista[$n] = $lista[$n].Replace('"' + $img + '"', '"' + $alvo + '"')
        Add-Correcao -Tipo "PICTURE_ARQUIVO_INEXISTENTE" -Linha ($n + 1) -Original ".Picture = `"$img`"" -Corrigido ".Picture = `"$alvo`" ($fonte)" -Descricao ("Pattern #204: '$img' nao existe em vbmp\ e o VFP9 aceita Picture inexistente SEM erro - o controle so nao " + "desenha icone (no FormCliente o botao Visualizar aparecia so com texto no meio de cinco com icone, e nada " + "no log). O migrador inventa o nome a partir da acao em vez de transcrever o do SCX legado, e a grafia real " + "diverge: o inventario tem 'cadastro_vizualizar_60.jpg' (com Z, typo do proprio arquivo) e so nos tamanhos " + "que existem - o sufixo _26/_60 nem corresponde ao tamanho real, todos os icones sao 32x32. Substituto " + "resolvido por: $fonte. Origem: Erro162 (2026-09-17, FormCliente 'Cadastro de Clientes'; o sweep pegou 54 " + "sites em 20 forms).")
        Write-Host "[Pattern #204] linha $($n + 1): $img -> $alvo ($fonte)" -ForegroundColor Green
    }

    return $lista.ToArray()
}

function ConvertTo-ChaveImagem {
    # Normaliza Caption/Name para casar migrado <-> legado.
    # Resolve CHR(N) do migrado e o hotkey "\<" do legado; remove acento.
    param([string]$Texto)
    if ([string]::IsNullOrEmpty($Texto)) { return "" }
    $t = [regex]::Replace($Texto, 'CHR\((\d+)\)', { [char][int]$args[0].Groups[1].Value })
    $t = $t -replace '"', '' -replace '\+', '' -replace '\\<', ''
    $t = $t.Normalize([Text.NormalizationForm]::FormD)
    $t = -join ($t.ToCharArray() | Where-Object { [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne [Globalization.UnicodeCategory]::NonSpacingMark })
    $t = $t -replace '[^A-Za-z0-9]', ''
    return $t.ToLowerInvariant()
}

function Corrigir-SelfDentroDeWith {
    # Pattern #209 (Erro174, 2026-09-23) - AUTO-FIX.
    #
    # `.Self` NAO existe em VFP9 - eh de Delphi/Object Pascal. Dentro de um bloco
    # `WITH <expr>` nao ha como referenciar o proprio objeto com ponto: tem de se
    # repetir a expressao do WITH (ou usar uma variavel apontando para ela).
    #
    # Medido no VFP9 em 2026-09-23:
    #   WITH obj / PEMSTATUS(.Self, "x", 5)  -> ERRO "Property SELF is not found."
    #   PEMSTATUS(obj, "Self", 5)            -> .F.  (objeto nao tem Self)
    #   PEMSTATUS(<expr do WITH>, "x", 5)    -> OK
    #   PEMSTATUS(<variavel>, "x", 5)        -> OK
    #
    # COMPILA LIMPO e so estoura em RUNTIME. Quando o metodo nao tem TRY/CATCH, o
    # usuario ve o "Program Error" CRU do VFP, nao o MostrarErro do form - foi assim
    # no Erro174, ao clicar Incluir (BtnIncluirClick -> AjustarBotoesPorModo).
    #
    # AUTO-FIX seguro: ao contrario de outros casos deste corretor, aqui nao ha
    # ambiguidade nenhuma - a expressao correta eh exatamente a do WITH que abre o
    # bloco, esta na mesma regiao do arquivo e nao depende do dump do legado nem de
    # julgamento. So NAO muta quando nao da para resolver com certeza:
    #   - `.Self` fora de qualquer WITH
    #   - expressao do WITH contendo macro/substituicao (`&`, `$`)
    param(
        [string[]]$Linhas,
        [string]$Arquivo
    )

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $pilha = New-Object System.Collections.ArrayList
    $nFix  = 0
    $nWarn = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $t = $Linhas[$i]
        $trim = $t.Trim()

        if ($trim -eq '' -or $trim.StartsWith('*') -or $trim.StartsWith('&&')) { continue }

        if ($trim -match '(?i)^WITH\s+(.+?)(\s*&&.*)?$') {
            [void]$pilha.Add($matches[1].Trim())
            continue
        }
        if ($trim -match '(?i)^ENDWITH\b') {
            if ($pilha.Count -gt 0) { $pilha.RemoveAt($pilha.Count - 1) }
            continue
        }

        if ($t -notmatch '(?i)\.\s*self\b') { continue }

        if ($pilha.Count -eq 0) {
            $nWarn++
            Write-Host "[Pattern #209 WARN] linha $($i + 1): .Self FORA de qualquer WITH" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-209-SELF-FORA-DE-WITH" -Linha ($i + 1) -Original $trim -Corrigido "(nao mutado - sem WITH para resolver)" `
                -Descricao ("Pattern #209 WARNING: `.Self` nao existe em VFP9 (eh de Delphi/Object Pascal) e aqui aparece " +
                            "FORA de qualquer bloco WITH, entao nao ha expressao de onde tirar o objeto. Trocar a mao pela " +
                            "referencia correta (THIS, uma variavel local, ou o caminho completo do objeto). " +
                            "Origem: Erro174 (2026-09-23).")
            continue
        }

        $expr = $pilha[$pilha.Count - 1]
        if ($expr -match '[&$]') {
            $nWarn++
            Write-Host "[Pattern #209 WARN] linha $($i + 1): expressao do WITH tem macro - nao mutado" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-209-SELF-WITH-MACRO" -Linha ($i + 1) -Original $trim -Corrigido "(nao mutado - WITH com macro)" `
                -Descricao ("Pattern #209 WARNING: `.Self` nao existe em VFP9, mas a expressao do WITH que abre este bloco " +
                            "(``$expr``) contem macro/substituicao - repetir a expressao poderia mudar o significado. " +
                            "Trocar a mao. Origem: Erro174 (2026-09-23).")
            continue
        }

        $novo = [regex]::Replace($t, '(?i)\.\s*self\b', $expr)
        if ($novo -ne $t) {
            $Linhas[$i] = $novo
            $nFix++
            Add-Correcao -Tipo "SELF_DENTRO_DE_WITH" -Linha ($i + 1) -Original $trim -Corrigido $novo.Trim() `
                -Descricao ("Pattern #209: `.Self` NAO existe em VFP9 - eh de Delphi/Object Pascal. Dentro de um bloco " +
                            "``WITH <expr>`` nao ha como referenciar o proprio objeto com ponto: a forma correta eh repetir " +
                            "a expressao do WITH. Medido no VFP9 em 2026-09-23: ``.Self`` dentro de WITH estoura " +
                            "**Property SELF is not found** e ``PEMSTATUS(obj, `"Self`", 5)`` devolve .F. - o objeto nao tem " +
                            "essa propriedade. COMPILA LIMPO e so quebra em RUNTIME; sem TRY/CATCH no metodo, o usuario ve o " +
                            "``Program Error`` CRU do VFP em vez do MostrarErro do form. Substituido pela expressao do WITH " +
                            "mais interno (``$expr``), que eh a unica leitura possivel - por isso este pattern eh AUTO-FIX e " +
                            "nao WARNING. Sweep 2026-09-23: 83 sites em 4 forms (Formgpd 6, FormPAT 24, FormPEN 18, " +
                            "FormROM 35). Origem: Erro174 (2026-09-23, ao clicar Incluir no Cadastro de Grupo de Produto).")
        }
    }

    if ($nFix -gt 0) {
        Write-Host "[Pattern #209] $nFix ocorrencia(s) de .Self dentro de WITH resolvida(s)" -ForegroundColor Green
    }

    return $Linhas
}

function Corrigir-BotoesCrudNaoReabilitadosNaVolta {
    # Pattern #210 (Erro176, 2026-09-24) - AUTO-FIX + WARNING.
    #
    # `AjustarBotoesPorModo` DESABILITA os botoes CRUD da pagina Lista
    # (Incluir/Visualizar/Alterar/Excluir/Buscar) quando o modo sai de "LISTA",
    # mas so eh chamado ao ENTRAR em edicao (BtnIncluirClick / BtnAlterarClick /
    # BtnVisualizarClick). O caminho de VOLTA - BtnSalvarClick -> AlternarPagina(1)
    # e BtnCancelarClick - troca a pagina e recarrega a lista SEM nunca reabilitar
    # os botoes: o usuario grava, volta para a Lista e a tela fica inutilizavel,
    # com os 5 botoes cinza e so o Encerrar vivo.
    #
    # NAO estoura, NAO aparece em log e NAO quebra compilacao - o defeito eh um
    # estado que ninguem restaura. Por isso passa por todos os gates.
    #
    # O ponto canonico do conserto eh o FIM de `AlternarPagina`, que ja eh o funil
    # de TODO caminho de volta (Salvar, Cancelar, Confirmar, Exp/ImpXML). Forms de
    # referencia que ja nascem certos: Formcfi, Formcnl, FormFNF, FormFte, FormOcc.
    #
    # Medido no VFP9 em 2026-09-24 (Formgpd, harness instanciando o form):
    #   MODO INCLUIR : Incluir=.F. ... Buscar=.F.
    #   VOLTA LISTA  : Incluir=.T. ... Buscar=.T.   <- so DEPOIS da chamada injetada
    #
    # So muta quando ha certeza:
    #   - o AjustarBotoesPorModo do arquivo realmente DESABILITA por modo (RHS
    #     diferente de `.T.` literal). Form que so liga botao nao tem este defeito;
    #   - existe `PROCEDURE AlternarPagina` e ela ainda NAO chama o metodo;
    #   - ha ancora deterministica para a injecao (o ENDIF do bloco
    #     `IF par_nPagina = 1`, o ENDCASE do DO CASE, ou a linha do ActivePage).
    #
    # WARNING (sem mutar o modo) quando o bloco de volta NAO faz
    # `this_cModoAtual = "LISTA"`: nesse caso a reabilitacao depende de CADA caller
    # lembrar de trocar o modo ANTES de chamar - foi o caso de FormSET (cujo
    # BtnSalvarClick nao trocava) e de Formemp/Formsigpdmp7/FormSRV/FormDpi.
    param(
        [string[]]$Linhas,
        [string]$Arquivo
    )

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # ---- 1) O AjustarBotoesPorModo deste arquivo desabilita botao CRUD por modo?
    $idxAjustar = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+AjustarBotoesPorModo\b') {
            $idxAjustar = $i
            break
        }
    }
    if ($idxAjustar -lt 0) { return $Linhas }

    $fimAjustar = $Linhas.Count - 1
    for ($i = $idxAjustar + 1; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*ENDPROC\b') { $fimAjustar = $i; break }
    }

    # O `Enabled` tem de depender do MODO, nao de outra coisa. Medido em 2026-09-24:
    # aceitar "qualquer RHS diferente de .T." acusa 7 forms que NAO tem este defeito -
    # neles o botao depende de TER REGISTRO (`loc_lTemRegistro`, de RECCOUNT) ou de
    # PERMISSAO (`!THIS.InibeAlterar`), e eh recalculado sempre que a lista muda.
    # Por isso: coletar as locais derivadas de `this_cModoAtual` e exigir que o RHS
    # cite a property ou uma dessas locais.
    $varsDeModo = New-Object System.Collections.Generic.HashSet[string]
    for ($i = $idxAjustar; $i -le $fimAjustar; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+)$') {
            $var = $matches[1]
            $val = $matches[2]
            if ($val -match '(?i)this_cModoAtual') { [void]$varsDeModo.Add($var.ToLowerInvariant()) }
        }
    }

    $desabilitaPorModo = $false
    for ($i = $idxAjustar; $i -le $fimAjustar; $i++) {
        if ($Linhas[$i] -match '(?i)cmd_4c_(Incluir|Visualizar|Alterar|Excluir|Buscar)\s*\.\s*Enabled\s*=\s*(.+)$') {
            $rhs = ($matches[2] -replace '&&.*$', '').Trim()
            if ($rhs -match '(?i)^\.[TF]\.$') { continue }
            if ($rhs -match '(?i)this_cModoAtual') { $desabilitaPorModo = $true; break }
            foreach ($v in $varsDeModo) {
                if ($rhs -match ('(?i)\b' + [regex]::Escape($v) + '\b')) { $desabilitaPorModo = $true; break }
            }
            if ($desabilitaPorModo) { break }
        }
    }
    if (-not $desabilitaPorModo) { return $Linhas }

    # ---- 1b) O metodo eh mesmo CHAMADO ao entrar em edicao?
    #
    # Sem esta checagem o pattern eh LARGO DEMAIS. Medido em 2026-09-24 sobre os
    # forms do projeto: o criterio "desabilita por modo + AlternarPagina nao chama"
    # acusa 43 arquivos, contra os 15 que realmente tem o defeito. A diferenca sao
    # dois grupos que NAO devem ser mutados:
    #   - metodo DEFINIDO e NUNCA CHAMADO (FormACE, FormBAL, FormClf, Formcmp,
    #     FormMun, FormOrg, ...): os botoes nunca chegam a ser desligados, e injetar
    #     a chamada faria o metodo passar a RODAR - mudanca de comportamento em form
    #     que nao tem bug nenhum;
    #   - metodo ja chamado em OUTRO ponto do caminho de volta - BtnSalvarClick /
    #     BtnConfirmarClick / CarregarLista (FormICM, FormTop, FormTot, FormObs,
    #     FormMPD, FormSigPrCtc, FormSIGPRLNC): ja correto, a injecao so duplicaria.
    #
    # `BtnCancelarClick` sozinho NAO conta como caminho de volta coberto: quem so
    # chama de la continua quebrado na GRAVACAO, que eh o sintoma reportado
    # (FormDpi, FormOrc, FormSET, FormSigPrCtr).
    # Alem disso, a chamada tem de estar nos handlers que ENTRAM em edicao. Eh a
    # assinatura exata do defeito, e eh o que separa dos 7 falsos positivos acima:
    # neles o metodo eh chamado de InicializarForm/LimparCampos/BOParaForm/
    # BtnBuscarClick, que rodam quando a lista muda - ali o estado ja se refaz.
    $nChamadas    = 0
    $entraEmEdicao = $false
    $cobreRetorno = $false
    $procAtual    = ''
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+([A-Za-z0-9_]+)') {
            $procAtual = $matches[3]
        }
        if ($i -ge $idxAjustar -and $i -le $fimAjustar) { continue }
        if ($Linhas[$i] -match '(?i)AjustarBotoesPorModo\s*\(') {
            $nChamadas++
            if ($procAtual -match '(?i)^(BtnIncluirClick|BtnAlterarClick|BtnVisualizarClick)$') { $entraEmEdicao = $true }
            if ($procAtual -match '(?i)^(BtnSalvarClick|BtnConfirmarClick|CarregarLista)$')     { $cobreRetorno  = $true }
        }
    }
    if ($nChamadas -eq 0 -or -not $entraEmEdicao -or $cobreRetorno) { return $Linhas }

    # ---- 2) Existe AlternarPagina e ela ainda nao chama o metodo?
    $idxAlternar = -1
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+AlternarPagina\b') {
            $idxAlternar = $i
            break
        }
    }
    if ($idxAlternar -lt 0) {
        Write-Host "[Pattern #210 WARN] AjustarBotoesPorModo desabilita botao CRUD e o form nao tem AlternarPagina" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-210-SEM-ALTERNARPAGINA" -Linha ($idxAjustar + 1) -Original $Linhas[$idxAjustar].Trim() -Corrigido "(nao mutado - sem AlternarPagina)" `
            -Descricao ("Pattern #210 WARNING: este form DESABILITA os botoes CRUD da Lista conforme o modo, mas nao tem " +
                        "``PROCEDURE AlternarPagina`` para servir de funil de volta. Conferir a mao que o caminho de VOLTA " +
                        "(BtnSalvarClick / BtnCancelarClick) chama ``THIS.AjustarBotoesPorModo()`` depois de repor o modo " +
                        "para LISTA - senao, apos gravar, os botoes ficam cinza. Origem: Erro176 (2026-09-24).")
        return $Linhas
    }

    $fimAlternar = $Linhas.Count - 1
    for ($i = $idxAlternar + 1; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*ENDPROC\b') { $fimAlternar = $i; break }
    }

    for ($i = $idxAlternar; $i -le $fimAlternar; $i++) {
        if ($Linhas[$i] -match '(?i)AjustarBotoesPorModo\s*\(') { return $Linhas }
    }

    # ---- 3) Ancora de injecao, em ordem de preferencia
    $idxAncora = -1
    $blocoVoltaInicio = -1
    $blocoVoltaFim    = -1

    for ($i = $idxAlternar; $i -le $fimAlternar; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*IF\s+par_nPagina\s*={1,2}\s*1\s*(&&.*)?$') {
            $nivel = 1
            for ($j = $i + 1; $j -le $fimAlternar; $j++) {
                $tj = $Linhas[$j].Trim()
                if ($tj -match '(?i)^IF\b')    { $nivel++ }
                if ($tj -match '(?i)^ENDIF\b') {
                    $nivel--
                    if ($nivel -eq 0) { $idxAncora = $j; $blocoVoltaInicio = $i; $blocoVoltaFim = $j; break }
                }
            }
            break
        }
    }

    if ($idxAncora -lt 0) {
        for ($i = $idxAlternar; $i -le $fimAlternar; $i++) {
            if ($Linhas[$i] -match '(?i)^\s*ENDCASE\b') { $idxAncora = $i; break }
        }
    }
    if ($idxAncora -lt 0) {
        for ($i = $idxAlternar; $i -le $fimAlternar; $i++) {
            if ($Linhas[$i] -match '(?i)ActivePage\s*=\s*par_nPagina') { $idxAncora = $i; break }
        }
    }

    if ($idxAncora -lt 0) {
        Write-Host "[Pattern #210 WARN] AlternarPagina sem ancora deterministica - nao mutado" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-210-SEM-ANCORA" -Linha ($idxAlternar + 1) -Original $Linhas[$idxAlternar].Trim() -Corrigido "(nao mutado - sem ancora)" `
            -Descricao ("Pattern #210 WARNING: os botoes CRUD sao desabilitados por modo e ``AlternarPagina`` nunca chama " +
                        "``AjustarBotoesPorModo``, mas o corpo do metodo nao tem ancora segura (nem bloco " +
                        "``IF par_nPagina = 1``, nem ``ENDCASE``, nem a atribuicao de ``ActivePage``) para injetar a chamada. " +
                        "Acrescentar a mao no FIM do caminho de sucesso. Origem: Erro176 (2026-09-24).")
        return $Linhas
    }

    # ---- 4) O bloco de volta repoe o modo para LISTA?
    $repoeModo = $false
    if ($blocoVoltaInicio -ge 0) {
        for ($i = $blocoVoltaInicio; $i -le $blocoVoltaFim; $i++) {
            if ($Linhas[$i] -match '(?i)this_cModoAtual\s*=\s*"LISTA"') { $repoeModo = $true; break }
        }
    } else {
        for ($i = $idxAlternar; $i -le $fimAlternar; $i++) {
            if ($Linhas[$i] -match '(?i)this_cModoAtual\s*=\s*"LISTA"') { $repoeModo = $true; break }
        }
    }

    if (-not $repoeModo) {
        Write-Host "[Pattern #210 WARN] linha $($idxAncora + 1): AlternarPagina nao repoe this_cModoAtual = LISTA" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-210-MODO-NAO-REPOSTO" -Linha ($idxAncora + 1) -Original $Linhas[$idxAncora].Trim() -Corrigido "(chamada injetada - conferir o modo)" `
            -Descricao ("Pattern #210 WARNING: a chamada a ``THIS.AjustarBotoesPorModo()`` foi injetada no fim de " +
                        "``AlternarPagina``, mas este metodo NAO repoe ``THIS.this_cModoAtual = `"LISTA`"`` no caminho de " +
                        "volta - a reabilitacao passa a depender de CADA caller trocar o modo ANTES de chamar. Conferir " +
                        "BtnSalvarClick/BtnCancelarClick e, no padrao canonico, repor o modo dentro do proprio " +
                        "``AlternarPagina``. No Erro176 o FormSET gravava sem trocar o modo e continuaria com os botoes " +
                        "cinza mesmo com a chamada. Origem: Erro176 (2026-09-24).")
    }

    # ---- 5) Injeta a chamada logo APOS a ancora, com a indentacao da ancora
    $indent = ''
    if ($Linhas[$idxAncora] -match '^(\s*)') { $indent = $matches[1] }

    $novas = New-Object System.Collections.ArrayList
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        [void]$novas.Add($Linhas[$i])
        if ($i -eq $idxAncora) {
            [void]$novas.Add('')
            [void]$novas.Add($indent + '*-- Pattern #210 (Erro176): reabilita os botoes CRUD ao VOLTAR para a Lista')
            [void]$novas.Add($indent + 'THIS.AjustarBotoesPorModo()')
        }
    }

    Write-Host "[Pattern #210] chamada a AjustarBotoesPorModo injetada no fim de AlternarPagina (linha $($idxAncora + 1))" -ForegroundColor Green
    Add-Correcao -Tipo "BOTOES_CRUD_NAO_REABILITADOS" -Linha ($idxAncora + 1) -Original $Linhas[$idxAncora].Trim() -Corrigido "THIS.AjustarBotoesPorModo()" `
        -Descricao ("Pattern #210: ``AjustarBotoesPorModo`` DESABILITA os botoes CRUD da pagina Lista quando o modo sai de " +
                    "LISTA, mas so era chamado ao ENTRAR em edicao (BtnIncluir/BtnAlterar/BtnVisualizar). O caminho de " +
                    "VOLTA (BtnSalvarClick -> AlternarPagina(1), BtnCancelarClick) nunca reabilitava: o usuario grava, " +
                    "volta para a Lista e ve Incluir/Visualizar/Alterar/Excluir/Buscar cinza, so o Encerrar vivo. NAO " +
                    "estoura, NAO entra em log e NAO quebra compilacao - eh estado que ninguem restaura, por isso passa " +
                    "por todos os gates. A chamada foi injetada no FIM de ``AlternarPagina``, que ja eh o funil de todo " +
                    "caminho de volta. Medido no VFP9 em 2026-09-24 (Formgpd): antes, VOLTA LISTA = .F. nos 5 botoes; " +
                    "depois, .T. Sweep 2026-09-24: 15 forms (Formgpd, FormCAD, FormCNQ, Formemp, FormFti, FormLin, " +
                    "FormOCO, FormProduto, FormRPT, Formsigpdmp7, FormSRV, FormSET, FormOrc, FormSigPrCtr, FormDpi). " +
                    "Referencia: Formcfi, Formcnl, FormFNF, FormOcc. Origem: Erro176 (2026-09-24).")

    return $novas.ToArray()
}

function Corrigir-FormBuscaAuxiliarSemHandle {
    # Pattern #208 (Erro172, 2026-09-23) - WARNING-only.
    #
    # `CREATEOBJECT("FormBuscaAuxiliar", ...)` cujo PRIMEIRO argumento nao eh o
    # handle da conexao. A assinatura real eh:
    #   Init(par_nConn, par_cTabela, par_cCursor, par_cCampo, par_cValor,
    #        par_cTitulo, par_lBuscaExata, par_lMostraGrid, par_cFiltro)
    # e o Init faz `SQLEXEC(par_nConn, loc_cSQL, par_cCursor)` - o 1o argumento vai
    # DIRETO para o SQLEXEC. Passar a tabela/cursor/SELECT ali desloca TODOS os
    # argumentos e a consulta nunca acontece: o picker abre VAZIO.
    #
    # NAO estoura: o Init tem `IF VARTYPE(par_cTabela) != "C" / RETURN .T.`, e com
    # string em todos os argumentos ele segue adiante.
    #
    # WARNING-only de proposito: o argumento certo (tabela, cursor, campo, valor
    # inicial) depende do dump do legado de cada tela, e varios sites querem reusar
    # um cursor JA populado - o conserto muda de caso para caso. Auditoria em lote:
    # automation\VerificarFormBuscaAuxiliar.ps1.
    param(
        [string[]]$Linhas,
        [string]$Arquivo
    )

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i].Trim().StartsWith('*')) { continue }
        if ($Linhas[$i] -notmatch '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"') { continue }

        # a forma dominante quebra a chamada com ` ;` - juntar antes de ler o 1o arg,
        # senao o pattern le argumento vazio e acusa TODO site (medido: 86 falsos
        # positivos numa 1a versao da auditoria)
        $junta = $Linhas[$i]
        $j = $i
        while ($junta -match ';\s*$' -and $j + 1 -lt $Linhas.Count) {
            $junta = ($junta -replace ';\s*$', ' ') + $Linhas[$j + 1].Trim()
            $j++
        }

        $m = [regex]::Match($junta, '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"\s*,\s*(.+)$')
        if (-not $m.Success) { $i = $j; continue }   # sem argumento: modo manual

        # 1o argumento ate a virgula de TOPO (ignora virgula dentro de parenteses)
        $prof = 0; $prim = ''
        foreach ($ch in $m.Groups[1].Value.ToCharArray()) {
            if ($ch -eq '(') { $prof++ }
            elseif ($ch -eq ')') { if ($prof -eq 0) { break }; $prof-- }
            elseif ($ch -eq ',' -and $prof -eq 0) { break }
            $prim += $ch
        }
        $primeiro = $prim.Trim()
        if ($primeiro -eq '') { $i = $j; continue }

        $ok = ($primeiro -match '(?i)^(m\.)?gnConnHandle$') -or
              ($primeiro -match '(?i)^(m\.)?(loc_n|par_n|this_n)[A-Za-z0-9_]*$') -or
              ($primeiro -match '^\d+$')

        if (-not $ok) {
            Write-Host "[Pattern #208 WARN] linha $($i + 1): FormBuscaAuxiliar sem o handle no 1o argumento" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-208-BUSCAAUX-SEM-HANDLE" -Linha ($i + 1) -Original ($junta.Trim() -replace '\s+', ' ') `
                -Corrigido "(nao mutado - argumentos corretos dependem do legado)" `
                -Descricao ("Pattern #208 WARNING: o 1o argumento de CREATEOBJECT(`"FormBuscaAuxiliar`", ...) eh " +
                            "``par_nConn`` (o handle da conexao, normalmente ``gnConnHandle``), e aqui recebeu ``$primeiro``. " +
                            "A assinatura eh Init(par_nConn, par_cTabela, par_cCursor, par_cCampo, par_cValor, par_cTitulo, " +
                            "par_lBuscaExata, par_lMostraGrid, par_cFiltro), e o Init faz ``SQLEXEC(par_nConn, loc_cSQL, " +
                            "par_cCursor)``: o 1o argumento vai DIRETO para o SQLEXEC. Passar tabela/cursor/SELECT ali desloca " +
                            "TODOS os argumentos e a consulta nunca acontece - o picker abre VAZIO. NAO estoura, porque o Init " +
                            "tem ``IF VARTYPE(par_cTabela) != `"C`" / RETURN .T.`` e com string em tudo ele segue adiante. " +
                            "NAO foi mutado porque tabela/cursor/campo corretos vem do dump do legado da tela, e parte dos " +
                            "sites quer reusar um cursor JA populado. Auditoria em lote: " +
                            "automation\\VerificarFormBuscaAuxiliar.ps1. Sweep 2026-09-23: 55 sites em 16 forms. " +
                            "Origem: Erro172 (2026-09-23, Cadastro de Grupo de Produto).")
        }
        $i = $j
    }

    return $Linhas
}

function Corrigir-ControlsIndexadoPorNome {
    # Pattern #207 (Erro171, 2026-09-23, Formgpd linha 7800) - AUTO-FIX.
    #
    # `Controls` eh um array indexado por NUMERO. Passar o NOME do controle
    # COMPILA LIMPO e estoura em RUNTIME, com mensagem diferente conforme o contexto.
    #
    # Medido no VFP9 em 2026-09-23:
    #   Controls(1)                    -> OK, devolve o controle
    #   Controls("lbl_4c_Teste")       -> ERRO "Invalid subscript reference."
    #   WITH Controls("lbl_4c_Teste")  -> ERRO "CONTROLS is not an object."
    #   PEMSTATUS(pg, "lbl_4c_Teste", 5) -> .T.   <<< o guard NAO protege
    #   EVALUATE("pg.<nome>")                    -> OK
    #   STORE valor TO ("pg.<nome>.Prop")        -> OK
    #   WITH EVALUATE("pg.<nome>")               -> OK
    #
    # O `PEMSTATUS` que costuma guardar esses blocos devolve .T. (so verifica
    # existencia pelo nome), entao o IF entra e a linha seguinte quebra - a mesma
    # armadilha da regra #3 do CLAUDE.md.
    #
    # Alcancar membro por NOME eh exatamente o que a regra #15 ja normatiza:
    # EVALUATE para LEITURA, STORE ... TO (expr) para ATRIBUICAO.
    #
    # So muta quando o argumento eh INEQUIVOCAMENTE char (literal string, prefixo
    # loc_c/par_c/this_c da convencao do projeto, ou elemento de array que recebe
    # literais string no mesmo arquivo). Indice numerico e qualquer coisa que nao
    # de para classificar NAO sao tocados - Controls(N) eh o uso correto e
    # majoritario (402 sites no projeto contra 30 quebrados).
    param(
        [string[]]$Linhas,
        [string]$Arquivo
    )

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # arrays que recebem literais string neste arquivo => guardam NOMES de controle
    $arraysChar = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($l in $Linhas) {
        if ($l -match '(?i)^\s*((?:loc|par|this)_a[A-Za-z0-9_]*)\s*\(\s*\d+\s*\)\s*=\s*"') {
            [void]$arraysChar.Add($matches[1].ToLower())
        }
    }

    # .T. quando o argumento eh seguramente o NOME do controle
    $ehNome = {
        param($arg)
        $a = $arg.Trim()
        if ($a -match '^"[^"]*"$') { return $true }
        if ($a -match '(?i)^(m\.)?(loc_c|par_c|this_c)[A-Za-z0-9_]*$') { return $true }
        if ($a -match '(?i)^((?:loc|par|this)_a[A-Za-z0-9_]*)\s*\(') {
            return $arraysChar.Contains($matches[1].ToLower())
        }
        return $false
    }

    $saida = New-Object System.Collections.ArrayList
    $nFix  = 0
    $nWarn = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $t     = $linha.Trim()

        if ($t -eq '' -or $t.StartsWith('*') -or $t.StartsWith('&&') -or $linha -notmatch '(?i)\.Controls\s*\(') {
            [void]$saida.Add($linha); continue
        }

        $indent = ($linha -replace '^(\s*).*$', '$1')
        $nova   = $null

        # --- (1) WITH <obj>.Controls(<nome>)  ->  WITH EVALUATE("<obj>." + <nome>)
        if ($t -match '(?i)^WITH\s+([A-Za-z_][A-Za-z0-9_.]*)\.Controls\s*\(\s*((?:[^()]|\([^()]*\))+?)\s*\)\s*$') {
            $obj = $matches[1]; $arg = $matches[2]
            if (& $ehNome $arg) {
                $nova = "${indent}WITH EVALUATE(`"$obj.`" + $arg)"
            }
        }
        # --- (2) <obj>.Controls(<nome>).<Prop> = <rhs>  ->  STORE <rhs> TO ("<obj>." + <nome> + ".<Prop>")
        elseif ($t -match '(?i)^([A-Za-z_][A-Za-z0-9_.]*)\.Controls\s*\(\s*((?:[^()]|\([^()]*\))+?)\s*\)\.([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+)$') {
            $obj = $matches[1]; $arg = $matches[2]; $prop = $matches[3]; $rhs = $matches[4].Trim()
            # linha com continuacao (`;`) fica de fora: reescrever quebraria a continuacao
            if ((& $ehNome $arg) -and -not $rhs.EndsWith(';')) {
                $nova = "${indent}STORE $rhs TO (`"$obj.`" + $arg + `".$prop`")"
            }
        }

        if ($nova) {
            [void]$saida.Add($nova)
            $nFix++
            Add-Correcao -Tipo "CONTROLS_INDEXADO_POR_NOME" -Linha ($i + 1) -Original $t -Corrigido $nova.Trim() `
                -Descricao ("Pattern #207: ``Controls`` eh array indexado por NUMERO, nunca por nome. Medido no VFP9 em " +
                            "2026-09-23: ``Controls(`"nome`")`` em expressao estoura ``Invalid subscript reference`` e, dentro de " +
                            "``WITH``, ``CONTROLS is not an object`` - o form nao abre (Erro171: `"Erro ao inicializar FormGpd: " +
                            "CONTROLS is not an object. Linha 7800`"). COMPILA LIMPO. O ``PEMSTATUS(obj, `"nome`", 5)`` que " +
                            "costuma guardar esses blocos devolve .T. (so verifica existencia, nao protege), entao o IF entra e a " +
                            "linha seguinte quebra - mesma armadilha da regra #3. Para alcancar membro por NOME usa-se EVALUATE " +
                            "(leitura) e STORE ... TO (expr) (atribuicao), exatamente como a regra #15 do CLAUDE.md normatiza; " +
                            "medido: as duas formas funcionam, e ``WITH EVALUATE(...)`` tambem. Se o que se quer eh mesmo o " +
                            "INDICE, o padrao certo eh um helper nome->indice varrendo ControlCount (o Formccr tem " +
                            "``ObterIndiceControle``). Origem: Erro171 (2026-09-23, Cadastro de Grupo de Produto).")
            continue
        }

        # --- (3) leitura inline / forma que nao da para mutar com seguranca -> WARNING
        $mArg = [regex]::Match($t, '(?i)\.Controls\s*\(\s*((?:[^()]|\([^()]*\))+?)\s*\)')
        if ($mArg.Success -and (& $ehNome $mArg.Groups[1].Value)) {
            [void]$saida.Add($linha)
            $nWarn++
            Write-Host "[Pattern #207 WARN] linha $($i + 1): Controls(<nome>) - indexado por numero, a tela nao abre" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-207-CONTROLS-INDEXADO-POR-NOME" -Linha ($i + 1) -Original $t -Corrigido "(nao mutado - forma composta)" `
                -Descricao ("Pattern #207 WARNING: ``Controls`` eh array indexado por NUMERO e aqui recebe o NOME do controle. " +
                            "Compila limpo e estoura em runtime (``Invalid subscript reference`` em expressao, " +
                            "``CONTROLS is not an object`` dentro de WITH). NAO foi mutado porque a ocorrencia esta embutida numa " +
                            "expressao maior ou em linha com continuacao - reescrever automaticamente quebraria a linha. Trocar a " +
                            "mao por ``EVALUATE(`"<obj>.`" + <nome> + `".<Prop>`")`` na LEITURA e por " +
                            "``STORE <valor> TO (`"<obj>.`" + <nome> + `".<Prop>`")`` na ATRIBUICAO (regra #15 do CLAUDE.md). " +
                            "Origem: Erro171 (2026-09-23).")
            continue
        }

        [void]$saida.Add($linha)
    }

    if ($nFix -gt 0) {
        Write-Host "[Pattern #207] $nFix chamada(s) Controls(<nome>) convertida(s) para EVALUATE/STORE" -ForegroundColor Green
    }

    return $saida.ToArray()
}

function Corrigir-PropriedadeQueAClasseNaoTem {
    # Pattern #206 (Erro170, 2026-09-23, Formgpr linha 1066) - AUTO-FIX parcial.
    #
    # Atribuir `.Prop` a um controle cuja CLASSE BASE nao tem `Prop` NAO eh erro
    # de compilacao: estoura no Init, dentro do TRY do form, e o usuario ve
    #   "Erro ao inicializar Formgpr: Linha 1066 - Property FORECOLOR is not found"
    # Clicou no menu e a tela nao abriu.
    #
    # Medido no VFP9 em 2026-09-23 (PEMSTATUS + atribuicao real):
    #   OptionGroup  ForeColor NAO   BackColor SIM
    #   CommandGroup ForeColor NAO   BackColor SIM
    #   PageFrame    ForeColor NAO   BackColor NAO   BackStyle NAO
    #   ListBox      ForeColor NAO   BackColor NAO   (sao ItemForeColor/ItemBackColor)
    #   Shape        ForeColor NAO   ShapeType NAO   (sao BorderColor/FillColor/Curvature)
    #   ZOrderSet    NAO existe em NENHUMA classe em runtime (so no Form Designer)
    #   Container/Label/CommandButton/OptionButton/CheckBox/TextBox/Grid/Column/
    #   Header/Page: tem ForeColor e BackColor.
    #
    # A tabela abaixo eh deliberadamente ESTREITA: so combos que foram MEDIDOS.
    # A varredura completa (todas as classes, via AMEMBERS do proprio VFP) mora em
    # automation\VerificarPropriedadesInexistentes.ps1 + propriedades_baseclasses.txt,
    # que nao cabe aqui porque o corretor roda sem VFP disponivel.
    #
    # AUTO-FIX so onde a acao eh inequivoca e nada se perde:
    #   ZOrderSet / ShapeType -> REMOVER (bookkeeping do designer / propriedade do VB)
    # O resto vira WARNING: mover a cor para o lugar certo exige o dump do legado
    # (o SCX declara `Option1.ForeColor`, nos BOTOES - ver regra #33 do CLAUDE.md),
    # e adivinhar o alvo trocaria um crash por cor errada em silencio.
    param(
        [string[]]$Linhas,
        [string]$Arquivo
    )

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    # classe -> propriedades que ela NAO tem (UPPER)
    $semProp = @{
        'OPTIONGROUP'   = @('FORECOLOR', 'DISABLEDFORECOLOR')
        'COMMANDGROUP'  = @('FORECOLOR', 'DISABLEDFORECOLOR')
        'PAGEFRAME'     = @('FORECOLOR', 'BACKCOLOR', 'BACKSTYLE')
        'LISTBOX'       = @('FORECOLOR', 'BACKCOLOR')
        'SHAPE'         = @('FORECOLOR', 'SHAPETYPE')
    }
    # propriedades que NENHUMA classe tem em runtime
    $nuncaExiste = @('ZORDERSET', 'SHAPETYPE')
    # dessas, as que podem ser removidas sem perder nada
    $removivel   = @('ZORDERSET', 'SHAPETYPE')

    # sugestao de onde a propriedade realmente mora
    $ondeMora = @{
        'OPTIONGROUP.FORECOLOR'  = 'nos membros: WITH .Buttons(1) / .Buttons(2) (o SCX legado declara Option1.ForeColor)'
        'COMMANDGROUP.FORECOLOR' = 'nos membros: WITH .Buttons(N) (o SCX legado declara Command1.ForeColor)'
        'PAGEFRAME.FORECOLOR'    = 'na Page (PageFrame.PageN), que tem ForeColor e BackColor'
        'PAGEFRAME.BACKCOLOR'    = 'na Page (PageFrame.PageN), que tem ForeColor e BackColor'
        'PAGEFRAME.BACKSTYLE'    = 'na Page (PageFrame.PageN)'
        'LISTBOX.FORECOLOR'      = 'em ItemForeColor'
        'LISTBOX.BACKCOLOR'      = 'em ItemBackColor'
        'SHAPE.FORECOLOR'        = 'em BorderColor / FillColor'
    }

    # mapa nome do objeto -> classe base. Nome reaproveitado para classes
    # diferentes vira <<AMBIGUO>> e NAO eh tocado (colisao de nome, regra #11).
    $map = @{}
    foreach ($l in $Linhas) {
        if ($l -match '(?i)AddObject\s*\(\s*"([^"]+)"\s*,\s*"([^"]+)"') {
            $n = $matches[1]; $c = $matches[2].ToUpper()
            if ($map.ContainsKey($n) -and $map[$n] -ne $c) { $map[$n] = '<<AMBIGUO>>' } else { $map[$n] = $c }
        }
    }

    $saida  = New-Object System.Collections.ArrayList
    $stack  = New-Object System.Collections.ArrayList
    $nFix   = 0
    $nWarn  = 0

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        $t     = $linha.Trim()

        if ($t -eq '' -or $t.StartsWith('*') -or $t.StartsWith('&&')) {
            [void]$saida.Add($linha); continue
        }

        if ($t -match '(?i)^WITH\s+(.+?)(\s*&&.*)?$') {
            $expr = $matches[1].Trim()
            $cls  = $null
            # membro interno de grupo (.Buttons(N), .Pages(N)...) nao da para resolver
            if ($expr -notmatch '(?i)\.(Buttons|Pages|Columns|Controls|Objects)\s*\(' -and
                $expr -match '([A-Za-z0-9_]+)\s*$') {
                $ultimo = $matches[1]
                if ($map.ContainsKey($ultimo) -and $map[$ultimo] -ne '<<AMBIGUO>>') { $cls = $map[$ultimo] }
            }
            [void]$stack.Add($cls)
            [void]$saida.Add($linha); continue
        }

        if ($t -match '(?i)^ENDWITH\b') {
            if ($stack.Count -gt 0) { $stack.RemoveAt($stack.Count - 1) }
            [void]$saida.Add($linha); continue
        }

        # resolve (classe, propriedade) da atribuicao desta linha
        $clsAlvo  = $null
        $propAlvo = $null

        $clsWith = if ($stack.Count -gt 0) { $stack[$stack.Count - 1] } else { $null }
        if ($t -match '^\.([A-Za-z_][A-Za-z0-9_]*)\s*=[^=]') {
            $propAlvo = $matches[1].ToUpper()
            $clsAlvo  = $clsWith
        }
        elseif ($t -match '^([A-Za-z_][A-Za-z0-9_]*)\.([A-Za-z_][A-Za-z0-9_]*)\s*=[^=]') {
            $obj = $matches[1]; $propAlvo = $matches[2].ToUpper()
            if ($map.ContainsKey($obj) -and $map[$obj] -ne '<<AMBIGUO>>') { $clsAlvo = $map[$obj] }
        }

        if ($null -eq $propAlvo) { [void]$saida.Add($linha); continue }

        # a propriedade nao existe em classe nenhuma?
        $ehInexistente = $false
        if ($nuncaExiste -contains $propAlvo) {
            $ehInexistente = $true
        } elseif ($clsAlvo -and $semProp.ContainsKey($clsAlvo) -and ($semProp[$clsAlvo] -contains $propAlvo)) {
            $ehInexistente = $true
        }

        if (-not $ehInexistente) { [void]$saida.Add($linha); continue }

        if ($removivel -contains $propAlvo) {
            # AUTO-FIX: some com a linha, deixando o rastro em comentario
            $indent = ($linha -replace '^(\s*).*$', '$1')
            [void]$saida.Add("$indent*-- [#206] $($t) REMOVIDO: propriedade nao existe em runtime no VFP9")
            [void]$saida.Add("$indent*-- (bookkeeping do Form Designer / propriedade do VB). Atribuir estourava")
            [void]$saida.Add("$indent*-- `"Property $propAlvo is not found`" no Init e a tela nao abria. Erro170.")
            $nFix++
            Add-Correcao -Tipo "PROPRIEDADE_INEXISTENTE_REMOVIDA" -Linha ($i + 1) -Original $t -Corrigido "(linha removida)" `
                -Descricao ("Pattern #206: `.$propAlvo` NAO existe em runtime no VFP9 - eh bookkeeping do Form Designer " +
                            "(ZOrderSet, gravado no SCX) ou propriedade de outra linguagem (ShapeType eh do VB; no VFP o " +
                            "equivalente eh Curvature, cujo default ja eh o retangulo pretendido). Atribuir COMPILA LIMPO e " +
                            "estoura no Init do form, dentro do TRY, com `"Property $propAlvo is not found`" - o usuario " +
                            "clica no menu e a tela nao abre. Removida porque nada se perde: o equivalente em runtime de " +
                            "ZOrderSet eh o METODO ZOrder(), que o legado nao chama. Origem: Erro170 (2026-09-23).")
            continue
        }

        # WARNING: mover a cor exige o dump do legado
        [void]$saida.Add($linha)
        $nWarn++
        $dica = $ondeMora["$clsAlvo.$propAlvo"]
        if (-not $dica) { $dica = 'conferir a classe certa no dump do legado' }
        Write-Host "[Pattern #206 WARN] linha $($i + 1): $clsAlvo NAO tem .$propAlvo - a tela nao abre" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-206-PROPRIEDADE-QUE-A-CLASSE-NAO-TEM" -Linha ($i + 1) -Original $t -Corrigido "(nao mutado - alvo depende do legado)" `
            -Descricao ("Pattern #206 WARNING: a classe $clsAlvo NAO tem a propriedade $propAlvo (medido no VFP9 em " +
                        "2026-09-23 com PEMSTATUS e atribuicao real). Isto COMPILA LIMPO e estoura no Init do form, " +
                        "dentro do TRY, com `"Property $propAlvo is not found`" - o usuario clica no menu e a tela nao " +
                        "abre. A propriedade mora $dica. NAO foi mutado porque o valor certo tem de vir do dump do " +
                        "legado (tasks\\<task>\\*_form_codigo_fonte.txt): o SCX declara a cor nos MEMBROS " +
                        "(`Option1.ForeColor = 255,0,0`), e foi o migrador que a icou para o nivel do grupo. Ao " +
                        "transcrever, conferir tambem se os OUTROS botoes do form nao perderam o ForeColor que o " +
                        "legado declara - no Formgpr tres OptionGroups estavam sem o RGB(90,90,90). Ver regra #33 do " +
                        "CLAUDE.md e automation\\VerificarPropriedadesInexistentes.ps1. Origem: Erro170 (2026-09-23).")
    }

    if ($nFix -gt 0) {
        Write-Host "[Pattern #206] $nFix propriedade(s) inexistente(s) removida(s)" -ForegroundColor Green
    }

    return $saida.ToArray()
}

function Corrigir-SetPathMultiplasExpressoes {
    # Pattern #205 (Erro162_Aba1, 2026-09-17, config.prg) - AUTO-FIX.
    #
    # `SET PATH TO (a), (b), (c)` NAO funciona no VFP9: ele honra APENAS a
    # PRIMEIRA expressao entre parenteses e descarta as demais EM SILENCIO -
    # sem erro de compilacao, sem erro de runtime, sem nada no log.
    #
    # Medido no VFP9 (2026-09-17):
    #   SET PATH TO (pA), (pB), (pC)        -> SET("PATH") = "...\START"
    #   SET PATH TO (pA + "," + pB + "," + pC)
    #                                       -> SET("PATH") = "...\START,...\CLASSES\,...\UTILS\"
    #
    # No config.prg isso fez com que utils\, classes\, forms\ e icones\ NUNCA
    # estivessem no PATH. Consequencia visivel: os VCX legado Fortyus chamam
    # IsEmpty() no p-code compilado, o VFP procura isempty.prg pelo PATH e
    # estoura "File 'isempty.prg' does not exist" ao digitar em qualquer campo
    # com When - no FormCliente, ao preencher a Razao Social.
    #
    # ATENCAO - eh especifico do SET PATH. Medido na mesma sessao:
    #   SET PROCEDURE TO (a),(b),(c)  -> os TRES entram (funciona)
    #   SET CLASSLIB  TO (a),(b)      -> os DOIS entram (funciona)
    # Nesses dois a virgula separa arquivos de verdade; no SET PATH o argumento
    # eh UMA string com a lista, entao a virgula fora dos parenteses nao separa
    # nada - ela simplesmente encerra o comando.
    #
    # O conserto eh reescrita de EXPRESSAO, sem variavel nova:
    #   SET PATH TO (a + "," + b + "," + c)
    #
    # So auto-muta quando cada segmento eh um nome simples entre parenteses
    # (variavel ou propriedade). Qualquer coisa mais complexa vira WARNING.
    param(
        [string[]]$Linhas,
        [string]$Arquivo = ""
    )

    $lista = New-Object System.Collections.Generic.List[string]
    $n = 0
    $mudou = $false

    while ($n -lt $Linhas.Count) {
        $l = $Linhas[$n]

        if ($l -notmatch '(?i)^\s*SET\s+PATH\s+TO\s+\(') {
            $lista.Add($l); $n++; continue
        }

        # junta as linhas de continuacao VFP (terminadas em ";")
        $ini   = $n
        $bruto = $l
        $texto = ($l -replace ';\s*(&&.*)?$', '')
        while ($bruto -match ';\s*(&&.*)?$' -and ($n + 1) -lt $Linhas.Count) {
            $n++
            $bruto = $Linhas[$n]
            $texto = $texto + ' ' + ($bruto -replace '^\s+', '' -replace ';\s*(&&.*)?$', '')
        }

        $corpo = $texto -replace '(?i)^\s*SET\s+PATH\s+TO\s+', '' -replace '\s*(&&.*)?$', ''
        $segs  = $corpo -split '\)\s*,\s*\('

        if ($segs.Count -lt 2) {
            # so uma expressao: forma correta, nada a fazer
            for ($k = $ini; $k -le $n; $k++) { $lista.Add($Linhas[$k]) }
            $n++; continue
        }

        # normaliza os segmentos: tira o "(" do primeiro e o ")" do ultimo
        $nomes = @()
        for ($i = 0; $i -lt $segs.Count; $i++) {
            $s = $segs[$i].Trim()
            if ($i -eq 0)                 { $s = $s -replace '^\(', '' }
            if ($i -eq $segs.Count - 1)   { $s = $s -replace '\)$', '' }
            $nomes += $s.Trim()
        }

        $simples = $true
        foreach ($nm in $nomes) { if ($nm -notmatch '^[A-Za-z_][A-Za-z0-9_\.]*$') { $simples = $false } }

        $ind = ''
        if ($Linhas[$ini] -match '^(\s*)') { $ind = $matches[1] }

        if (-not $simples) {
            Write-Host "[Pattern #205 WARN] linha $($ini + 1): SET PATH com varias expressoes entre parenteses - so a 1a vale" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-205-SET-PATH-MULTIPLAS-EXPRESSOES" -Linha ($ini + 1) -Original ($texto.Trim()) -Corrigido "(nao mutado - segmento complexo)" -Descricao ("Pattern #205 WARNING: `SET PATH TO (a), (b), (c)` faz o VFP9 honrar APENAS a PRIMEIRA expressao entre " + "parenteses e descartar as demais EM SILENCIO - os diretorios seguintes nunca entram no PATH. Nao foi " + "mutado porque algum segmento nao eh um nome simples. Reescrever a mao concatenando numa string unica: " + "SET PATH TO (a + `",`" + b + `",`" + c). Atencao: isto eh especifico do SET PATH - SET PROCEDURE e " + "SET CLASSLIB com varias expressoes entre parenteses funcionam normalmente (medido). Origem: " + "Erro162_Aba1 (2026-09-17, config.prg).")
            for ($k = $ini; $k -le $n; $k++) { $lista.Add($Linhas[$k]) }
            $n++; continue
        }

        $expr = ($nomes -join ' + "," + ')
        $nova = $ind + 'SET PATH TO (' + $expr + ')'
        $lista.Add($nova)
        $mudou = $true

        Add-Correcao -Tipo "SET_PATH_MULTIPLAS_EXPRESSOES" -Linha ($ini + 1) -Original ($texto.Trim()) -Corrigido $nova.Trim() -Descricao ("Pattern #205: `SET PATH TO (a), (b), (c)` faz o VFP9 honrar APENAS a PRIMEIRA expressao entre parenteses " + "e descartar as demais EM SILENCIO - sem erro de compilacao, sem erro de runtime, nada no log. Medido em " + "2026-09-17: com 3 expressoes o SET(`"PATH`") ficava so com a 1a; concatenando numa string unica as tres " + "entram. No config.prg do projeto isso fazia utils\\, classes\\, forms\\ e icones\\ NUNCA estarem no PATH, " + "e o sintoma aparecia longe da causa: os VCX legado Fortyus chamam IsEmpty() no p-code, o VFP procurava " + "isempty.prg pelo PATH e estourava `"File 'isempty.prg' does not exist`" ao digitar num campo com When. " + "O conserto eh reescrita de expressao, sem variavel nova. Especifico do SET PATH: SET PROCEDURE e " + "SET CLASSLIB com varias expressoes entre parenteses funcionam (medido). Origem: Erro162_Aba1.")
        Write-Host "[Pattern #205] linha $($ini + 1): SET PATH com $($nomes.Count) expressoes -> concatenadas numa string unica" -ForegroundColor Green

        $n++
    }

    if (-not $mudou) { return $Linhas }
    return $lista.ToArray()
}

function Avisar-SqlExecSobreAliasDeGrid {
    # Pattern #211 (Erro179, 2026-09-30, Formgpd) - WARNING.
    #
    # SQLEXEC(handle, sql, "cursor_x") FECHA e RECRIA o alias. Se cursor_x for o
    # RecordSource de um Grid, o Grid perde o bind inteiro: medido no VFP9 contra
    # o banco real, grd_4c_PsgCad saiu de ColumnCount = 4 (com RecordSource, as 4
    # Column.ControlSource, headers e o CheckBox eleito CurrentControl) para
    # ColumnCount = 0 - um retangulo branco SEM cabecalho e SEM coluna.
    #
    # Sem erro, sem log, sem excecao. E como nada rebinda depois, a grade fica
    # morta pelo RESTO da vida do form: quem entrasse em ALTERAR uma vez via a
    # grade vazia tambem no INCLUIR seguinte.
    #
    # NAO eh auto-fix: o conserto exige (a) escolher um nome de cursor temporario
    # e (b) garantir que a lista de colunas do CREATE CURSOR e a do SELECT sejam
    # IDENTICAS, porque o APPEND FROM casa por NOME de campo. Nenhuma das duas
    # coisas se decide por regex.
    #
    # Detecta SO o caso perigoso: SQLEXEC cujo 3o argumento (literal) eh um alias
    # que o MESMO arquivo usa como .RecordSource, e SEM rebind nas 150 linhas
    # seguintes. O padrao canonico e SEGURO do projeto (CarregarLista: zera o
    # RecordSource, chama o BO/SQLEXEC e rebinda logo abaixo) NAO eh acusado.
    #
    # Sweep de calibracao em 2026-09-30 sobre os 932 .prg de forms + classes:
    #   janela  40 linhas -> 4 achados (3 falsos positivos: o rebind existe, so
    #                        esta mais abaixo - FormProduto e FormSigPrCtr)
    #   janela  80 linhas -> 3 achados (2 falsos positivos)
    #   janela 120 linhas -> 1 achado
    #   janela 150 linhas -> 1 achado  <- estabilizou
    # O unico achado real era Formgpd.CarregarSigcdcpo (aba Compos), CONFIRMADO
    # medindo no VFP9 (ColumnCount 4 -> 0) e corrigido. A janela de 150 linhas eh
    # o que separa defeito de rebind-mais-abaixo sem virar WARNING massivo.
    param([string[]]$Linhas, [string]$Arquivo)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $texto = $Linhas -join "`n"

    # aliases que este arquivo usa como RecordSource de algum Grid
    $aliases = @{}
    foreach ($m in [regex]::Matches($texto, '(?i)\.RecordSource\s*=\s*"([A-Za-z0-9_]+)"')) {
        $a = $m.Groups[1].Value
        if ($a -ne '') { $aliases[$a.ToLower()] = $true }
    }
    if ($aliases.Count -eq 0) { return $Linhas }

    # mapa metodo -> aliases que ESSE metodo rebinda, para reconhecer delegacao
    # (FormProduto.AplicarResultadoBusca faz o SQLEXEC e chama THIS.VincularGradeLista(),
    # que eh quem religa a grade - sem seguir isso o pattern acusaria 2 falsos positivos)
    $rebindPorMetodo = @{}
    $metodoAtual = ''
    for ($k = 0; $k -lt $Linhas.Count; $k++) {
        $mh = [regex]::Match($Linhas[$k], '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?(?:PROCEDURE|FUNCTION)\s+([A-Za-z0-9_]+)')
        if ($mh.Success) { $metodoAtual = $mh.Groups[1].Value.ToLower(); continue }
        $mr = [regex]::Match($Linhas[$k], '(?i)\.RecordSource\s*=\s*"([A-Za-z0-9_]+)"')
        if ($mr.Success -and $metodoAtual -ne '') {
            if (-not $rebindPorMetodo.ContainsKey($metodoAtual)) { $rebindPorMetodo[$metodoAtual] = @{} }
            $rebindPorMetodo[$metodoAtual][$mr.Groups[1].Value.ToLower()] = $true
        }
    }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $m = [regex]::Match($Linhas[$i], '(?i)SQLEXEC\s*\([^,]+,[^,]+,\s*"([A-Za-z0-9_]+)"\s*\)')
        if (-not $m.Success) { continue }

        $alias = $m.Groups[1].Value
        $aliasLower = $alias.ToLower()
        if (-not $aliases.ContainsKey($aliasLower)) { continue }

        # janela = ate o fim do PROCEDURE corrente, no maximo 150 linhas
        $fim = [Math]::Min($Linhas.Count - 1, $i + 150)
        for ($k = $i + 1; $k -le $fim; $k++) {
            if ($Linhas[$k] -match '(?i)^\s*END(PROC|FUNC)') { $fim = $k; break }
        }
        $trecho = ($Linhas[$i..$fim]) -join "`n"

        # rebind explicito do MESMO alias = padrao seguro
        if ($trecho -match ('(?i)\.RecordSource\s*=\s*"' + [regex]::Escape($alias) + '"')) { continue }

        # delegacao: chama THIS.<Metodo>() que rebinda esse alias = padrao seguro
        $delegou = $false
        foreach ($mc in [regex]::Matches($trecho, '(?i)THIS\.([A-Za-z0-9_]+)\s*\(')) {
            $nm = $mc.Groups[1].Value.ToLower()
            if ($rebindPorMetodo.ContainsKey($nm) -and $rebindPorMetodo[$nm].ContainsKey($aliasLower)) { $delegou = $true; break }
        }
        if ($delegou) { continue }

        Write-Host "[Pattern #211 WARN] linha $($i + 1): SQLEXEC sobre '$alias', que eh RecordSource de Grid - o Grid cai para ColumnCount = 0" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-211-SQLEXEC-SOBRE-ALIAS-DE-GRID" -Linha ($i + 1) -Original ($Linhas[$i].Trim()) -Corrigido "(nao mutado - exige cursor temporario + listas de colunas identicas)" -Descricao ("Pattern #211 WARNING: SQLEXEC(handle, sql, `"$alias`") FECHA e RECRIA o alias, e `"$alias`" eh usado " + "como .RecordSource de um Grid neste mesmo arquivo. O Grid perde RecordSource, todas as " + "Column.ControlSource, headers e o CurrentControl, e cai para ColumnCount = 0 - medido no VFP9: 4 -> 0. " + "A grade vira um retangulo BRANCO sem cabecalho e sem coluna, sem erro, sem log e sem excecao; e como " + "nada rebinda, fica morta pelo resto da vida do form (entrar em ALTERAR uma vez deixa o INCLUIR seguinte " + "vazio tambem). Nao ha rebind de .RecordSource = `"$alias`" nas 150 linhas seguintes. CONSERTO: nao " + "derrubar o alias - mandar o SQLEXEC para um cursor TEMPORARIO e recarregar o alias da grade com " + "SELECT <alias> / ZAP / APPEND FROM DBF(`"<tmp>`"), que preserva estrutura, RecordSource, ControlSource " + "e CurrentControl; fechar com GO TOP + Grid.Refresh. A lista de colunas do CREATE CURSOR e a do SELECT " + "tem de ser IDENTICAS (o APPEND FROM casa por NOME). Copiar o rebind do legado (mgradesgru: " + "RecordSource vazio + Requery + RecordSource + ControlSource + Refresh) NAO serve quando a Column tem " + "objeto posto por AddObject - mexer no ColumnCount recria as Columns e destroi o CheckBox/OptionGroup " + "eleito CurrentControl (regra #18). Skill: secao 229. Origem: Erro179 (Formgpd).")
    }

    return $Linhas
}

function Avisar-EncerrarSoltoNoFormEmLeft5 {
    # Pattern #223 (2026-11-23, FormFis) - WARNING-only.
    #
    # Antes do Erro501 (2026-10-07) o Pattern #182 aplicava o canonico
    # "cmd_4c_Encerrar.Left = 5" a QUALQUER WITH ...cmd_4c_Encerrar - inclusive
    # "WITH THIS.cmd_4c_Encerrar", botao direto no FORM (dialogos OPERACIONAIS),
    # cujo Left eh relativo ao form. O #182 foi restringido a cnt_4c_Saida, mas
    # o RESIDUO ficou: o Encerrar vai parar no canto esquerdo, por cima do
    # titulo da faixa (FormFis: legado cancela.Left = 724).
    #
    # NAO eh auto-fix: o Left certo vem do dump do legado (encontrados 367, 575,
    # 585, 660, 673, 701, 723, 725, 998). Sweep 2026-11-23: 12 sites, 10
    # corrigidos transcrevendo o dump; FormSigPdMp3 e Formsigprnfe ficaram sem
    # par no dump (revisar a mao).
    param([string[]]$Linhas, [string]$Arquivo)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -notmatch '(?i)^\s*WITH\s+THIS\.cmd_4c_Encerrar\s*$') { continue }
        for ($k = $i + 1; $k -lt [Math]::Min($Linhas.Count, $i + 12); $k++) {
            if ($Linhas[$k] -match '(?i)^\s*ENDWITH\b') { break }
            if ($Linhas[$k] -match '(?i)^\s*\.Left\s*=\s*5\s*$') {
                Write-Host "[Pattern #223 WARN] linha $($k + 1): cmd_4c_Encerrar direto no form com Left = 5 (residuo do #182)" -ForegroundColor Yellow
                Add-Correcao -Tipo "WARN-223-ENCERRAR-SOLTO-LEFT5" -Linha ($k + 1) -Original ($Linhas[$k].Trim()) `
                    -Corrigido "(nao mutado - transcrever o Left do botao Encerrar no dump do legado)" `
                    -Descricao ("Pattern #223 WARNING: WITH THIS.cmd_4c_Encerrar (botao filho direto do FORM, fora de " + "cnt_4c_Saida) com .Left = 5. O canonico Left=5 do CLAUDE.md #10 eh RELATIVO a cnt_4c_Saida; " + "aplicado a botao solto, joga o Encerrar no canto esquerdo, por cima do titulo. Era residuo do " + "Pattern #182 anterior ao Erro501. CONSERTO: Left do botao Encerrar/Sair/cancela no dump do " + "SCX (mesmo Top). Ref: FormFis (legado cancela.Left = 724).")
                break
            }
        }
    }

    return $Linhas
}

function Avisar-TextBoxBaixaSemMargem {
    # Pattern #224 (2026-11-23, erro380/FormCfb) - WARNING-only.
    #
    # TextBox com Height <= 18 so mostra o texto inteiro com Margin = 0 (ou 1)
    # e SpecialEffect = 1 (borda plana) - eh assim que o legado desenha as caixas
    # de 18px. Com a borda 3D e a margem padrao de 2px o texto sai CORTADO
    # embaixo ("1.00" vira meia linha). O migrador copia o Height do SCX e
    # descarta Margin/SpecialEffect; ou inventa Height = 18 quando o SCX nao
    # declara nada e a classe (fwget/fweditdata) da 23.
    #
    # NAO eh auto-fix: o valor certo vem do dump (Margin 0 ou 1, SpecialEffect,
    # ou Height da classe). Calibracao 2026-11-23: 65 sites em 6 forms; 55
    # corrigidos transcrevendo o dump, 9 restantes (Formacu, Formsigopind,
    # FormTbv txt_4c__descos).
    param([string[]]$Linhas, [string]$Arquivo)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -notmatch '(?i)AddObject\(\s*"(txt_4c_\w+)"\s*,\s*"TextBox"\s*\)') { continue }
        $nome = $Matches[1]
        # o bloco analisado eh o do WITH que termina NESTE nome - ha forms que criam
        # todos os objetos em sequencia e so depois abrem os WITH (Formacu); ler as
        # linhas seguintes ao AddObject pegaria o WITH do Label vizinho.
        $w = -1
        for ($k = $i + 1; $k -lt [Math]::Min($Linhas.Count, $i + 600); $k++) {
            if ($Linhas[$k] -match ('(?i)^\s*WITH\s+\S*\.' + [regex]::Escape($nome) + '\s*$')) { $w = $k; break } }
        if ($w -lt 0) { continue }
        $blk = @(); $k = $w + 1
        while ($k -lt $Linhas.Count -and $k -lt $w + 45 -and $Linhas[$k] -notmatch '(?i)^\s*ENDWITH\b') { $blk += $Linhas[$k]; $k++ }
        $b = $blk -join "`n"
        $mh = [regex]::Match($b, '(?im)^\s*\.Height\s*=\s*(\d+)\s*(&&.*)?$')
        if (-not $mh.Success -or [int]$mh.Groups[1].Value -gt 18) { continue }
        if ($b -match '(?im)^\s*\.Margin\s*=' -or $b -match '(?im)^\s*\.SpecialEffect\s*=\s*1\b') { continue }
        Write-Host "[Pattern #224 WARN] linha $($i + 1): $nome com Height = $($mh.Groups[1].Value) sem Margin/SpecialEffect=1 - texto corta" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-224-TEXTBOX-BAIXA-SEM-MARGEM" -Linha ($i + 1) -Original ($Linhas[$i].Trim()) `
            -Corrigido "(nao mutado - transcrever Margin/SpecialEffect/Height do dump)" `
            -Descricao ("Pattern #224 WARNING: $nome tem .Height = $($mh.Groups[1].Value) sem .Margin e sem .SpecialEffect = 1. " + "Com a borda 3D e a margem padrao (2px) o texto nao cabe e sai cortado embaixo. O legado desenha caixas " + "de 18px com Margin = 0/1 + SpecialEffect = 1; se o SCX nao declara Height, vale o da classe " + "(fwget/fweditdata = 23). CONSERTO: transcrever do dump. Ref: FormCfb (erro380).")
    }

    return $Linhas
}

function Avisar-GradeEditavelSemLiberarColuna {
    # Pattern #212 (Erro179, 2026-09-30, Formgpd) - WARNING, so com o DUMP confirmando.
    #
    # O migrador transcreve o Insert Into do cmdSInserir.Click legado e JOGA FORA
    # as linhas seguintes do bloco With, que sao o que torna a linha nova
    # utilizavel:
    #
    #   With ...GrdSigCdPsg
    #       .Column1.ReadOnly = .F.      <- SEM ISTO nao da para digitar nada
    #       .Refresh
    #       .Column1.SetFocus
    #   EndWith
    #
    # Sem o ReadOnly = .F. a coluna do codigo fica TRAVADA (o SCX declara
    # Column1.ReadOnly = .T. como default) e o usuario nao consegue digitar na
    # linha recem-criada. Compila limpo, nao da erro; o sintoma reportado eh
    # "nao consigo realizar a inclusao nessa grid".
    #
    # NAO eh auto-fix: qual coluna liberar, e se ela deve mesmo ser liberada, so
    # o dump do SCX legado diz - ha grades cuja Column1 eh somente-leitura de
    # proposito (codigo gerado pelo sistema).
    #
    # POR ISSO o pattern exige o DUMP, como #202/#203/#204: so avisa quando o
    # legado daquele form REALMENTE contem Column<N>.ReadOnly = .F.. Sem dump,
    # fica em silencio - nao ha como julgar.
    #
    # Calibracao em 2026-09-30 sobre os 932 .prg de forms + classes:
    #   sem o gate do dump  -> 13 achados, precisao ruim (varios delegam a um
    #                          Habilitar*/Repintar*, outros nem tem coluna
    #                          travada na grade em questao)
    #   com o gate do dump  -> 3 achados (FormCLC, FormEnd, FormSigPdMp9); dos
    #                          20 forms candidatos, so 4 tinham
    #                          Column<N>.ReadOnly = .F. no legado - o 4o era o
    #                          proprio Formgpd, ja corrigido.
    # Evita o WARNING massivo (ver feedback_warning_massivo_verificar_premissa).
    param([string[]]$Linhas, [string]$Arquivo)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $texto = $Linhas -join "`n"
    # so faz sentido onde alguma Column nasce ReadOnly
    if ($texto -notmatch '(?im)^\s*\.?Column\d+\.ReadOnly\s*=\s*\.T\.') { return $Linhas }

    # GATE: o legado deste form libera alguma coluna de grade?
    $taskDir = $null
    try { $taskDir = Get-TaskDirDoForm -Arquivo $Arquivo } catch { $taskDir = $null }
    if (-not $taskDir) { return $Linhas }
    $dump = Get-ChildItem $taskDir -Filter '*_form_codigo_fonte.txt' -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $dump) { return $Linhas }
    $legado = Get-Content $dump.FullName -Raw -ErrorAction SilentlyContinue
    if (-not $legado) { return $Linhas }
    $nLegado = ([regex]::Matches($legado, '(?i)\.Column\d+\.ReadOnly\s*=\s*\.F\.')).Count
    if ($nLegado -lt 1) { return $Linhas }

    $ini = -1
    $nome = ''
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mh = [regex]::Match($Linhas[$i], '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?PROCEDURE\s+([A-Za-z0-9_]+)')
        if ($mh.Success) {
            if ($ini -ge 0) { Test-GradeEditavelHandler -Linhas $Linhas -Ini $ini -Fim ($i - 1) -Nome $nome -NLegado $nLegado -Dump $dump.Name }
            $nome = $mh.Groups[1].Value
            $ini = $i
            continue
        }
        if ($Linhas[$i] -match '(?i)^\s*ENDPROC') {
            if ($ini -ge 0) { Test-GradeEditavelHandler -Linhas $Linhas -Ini $ini -Fim $i -Nome $nome -NLegado $nLegado -Dump $dump.Name }
            $ini = -1
            $nome = ''
        }
    }

    return $Linhas
}

function Test-GradeEditavelHandler {
    # auxiliar do Pattern #212
    param([string[]]$Linhas, [int]$Ini, [int]$Fim, [string]$Nome, [int]$NLegado, [string]$Dump)

    if ($Ini -lt 0 -or $Fim -le $Ini) { return }
    if ($Nome -notmatch '(?i)(Inserir|Incluir|AddLinha|AdicionarLinha)') { return }

    $corpo = ($Linhas[$Ini..$Fim]) -join "`n"
    if ($corpo -notmatch '(?i)(INSERT\s+INTO\s+[A-Za-z0-9_]+|APPEND\s+BLANK)') { return }
    # ja libera alguma coluna? entao esta certo
    if ($corpo -match '(?i)\.ReadOnly\s*=\s*\.F\.') { return }
    # delega a um metodo que cuida disso (HabilitarEdicaoGrid, Repintar*(.F.))?
    if ($corpo -match '(?i)THIS\.(Habilitar|Repintar|Liberar)[A-Za-z0-9_]*\s*\(') { return }

    # A GRADE que este handler toca tem mesmo alguma coluna TRAVADA? O gate do
    # dump eh por ARQUIVO; sem esta correlacao o pattern acusa handler de grade
    # totalmente editavel. Medido no Formgpd: grd_4c_Compos declara as 4 colunas
    # com ReadOnly = .F. e grd_4c_Prazos nao declara nenhuma - os dois handlers
    # eram falso positivo; so grd_4c_Codificacao tem Column1.ReadOnly = .T..
    # Handler que nao nomeia grade nenhuma nao da para julgar: fica em silencio.
    $grades = [regex]::Matches($corpo, '(?i)\b(grd_4c_[A-Za-z0-9_]+)') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
    if (-not $grades -or $grades.Count -eq 0) { return }
    $texto = $Linhas -join "`n"
    $temTravada = $false
    foreach ($g in $grades) {
        # forma qualificada: <alias>.grd_4c_X.ColumnN.ReadOnly = .T.
        if ($texto -match ('(?i)' + [regex]::Escape($g) + '\.Column\d+\.ReadOnly\s*=\s*\.T\.')) { $temTravada = $true; break }
        # forma WITH: WITH ....grd_4c_X ... .ColumnN.ReadOnly = .T. ... ENDWITH
        foreach ($mw in [regex]::Matches($texto, ('(?is)WITH[^\r\n]*\.' + [regex]::Escape($g) + '[^\r\n]*\r?\n(.*?)ENDWITH'))) {
            if ($mw.Groups[1].Value -match '(?i)\.Column\d+\.ReadOnly\s*=\s*\.T\.') { $temTravada = $true; break }
        }
        if ($temTravada) { break }
    }
    if (-not $temTravada) { return }

    Write-Host "[Pattern #212 WARN] linha $($Ini + 1): $Nome insere linha na grade mas nao libera Column.ReadOnly (legado tem $NLegado site(s))" -ForegroundColor Yellow
    Add-Correcao -Tipo "WARN-212-GRADE-EDITAVEL-SEM-LIBERAR-COLUNA" -Linha ($Ini + 1) -Original ("PROCEDURE " + $Nome) -Corrigido "(nao mutado - qual coluna liberar vem do dump do SCX legado)" -Descricao ("Pattern #212 WARNING: o handler $Nome insere linha no cursor da grade (INSERT INTO / APPEND BLANK) mas " + "NAO contem nenhum .ReadOnly = .F., e este arquivo declara Column<N>.ReadOnly = .T.. O dump do legado " + "($Dump) tem $NLegado ocorrencia(s) de Column<N>.ReadOnly = .F. - conferir se alguma pertence a este " + "handler. No legado o cmdSInserir.Click NAO termina no Insert Into: vem logo depois um bloco With <grade> " + "com .Column1.ReadOnly = .F. + .Refresh + .Column1.SetFocus. Sem o ReadOnly = .F. a coluna fica TRAVADA e " + "o usuario nao consegue digitar NADA na linha recem-criada - compila limpo, nao da erro, e o sintoma " + "reportado eh `"nao consigo realizar a inclusao nessa grid`". Conferir tambem, no mesmo handler: o guard " + "do .When do botao (InList(pcEscolha,'INSERIR','ALTERAR') MAIS campo-chave preenchido, lido do TEXTBOX e " + "nao do BO - em INCLUIR o valor so chega ao BO no FormParaBO), as colunas do INSERT que nao aparecem na " + "tela (regra #22) e o gerador de PK, que eh fUniqueIds() e nao SYS(2015). E quem TRANCA tem de destrancar " + "no caminho de volta (regra #40): o reset para .T. mora no funil que repinta a grade, nunca so no botao " + "que insere. Skill: secao 230. Origem: Erro179 (Formgpd).")
}

# =============================================================================
# Pattern #213 (Erro501, 2026-10-06, FormUfs) - AUTO-FIX.
# Linha mutilada pelo Pattern #73 antigo ($Matches sobrescrito):
#   ERRADO:  chk.Value = (bo.this_nX .Value = IIF(bo.this_nX = 1, 1, 0))
#   CORRETO: chk.Value = IIF(bo.this_nX = 1, 1, 0)
# Property de BO nao tem .Value -> "Unknown member THIS_NX" em RUNTIME, so ao
# carregar um registro (Alterar/Visualizar). Compila limpo. O IIF de dentro ja eh
# exatamente a atribuicao pretendida, e o \1 exige que seja a MESMA property dos
# dois lados - sem ambiguidade, por isso eh mutacao e nao WARNING.
# Cobre tambem a forma dentro de WITH (.this_nX .Value = IIF(.this_nX = 1, 1, 0)).
# =============================================================================
function Corrigir-PropertyBOComValueMutilada {
    param([string[]]$Linhas)

    $re = '\(\s*((?:THIS|loc_\w+)?\.[\w.]*this_\w+)\s+\.Value\s*=\s*(IIF\(\s*\1\s*=\s*1\s*,\s*1\s*,\s*0\s*\))\s*\)'
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*(\*|&&)') { continue }
        if ($linha -notmatch $re) { continue }
        $nova = [regex]::Replace($linha, $re, '$2')
        Write-Host "[Pattern #213] linha $($i + 1): property de BO com .Value mutilada -> IIF direto" -ForegroundColor Green
        Add-Correcao -Tipo "PROPERTY_BO_COM_VALUE_MUTILADA" -Linha ($i + 1) -Original $linha.Trim() -Corrigido $nova.Trim() -Descricao ("Pattern #213: linha mutilada pelo Pattern #73 antigo - (bo.this_nX .Value = IIF(...)) referencia " + ".Value numa property NUMERICA de BO e estoura `"Unknown member THIS_NX`" ao carregar registro " + "(Alterar/Visualizar). Mantido so o IIF, que eh a atribuicao pretendida. Origem: Erro501 (FormUfs).")
        $Linhas[$i] = $nova
    }
    return $Linhas
}

# =============================================================================
# Pattern #214 (Erro191, 2026-10-07, FormSIGPRLNC) - WARNING, nunca muta.
# Validacao de CELULA de grade (lookup/picker ao sair da coluna) posta num
# handler de AfterRowColChange que filtra pela coluna:
#   PROCEDURE GradeAfterRowColChange(par_nColIndex)
#       IF par_nColIndex != 1 / RETURN      <- nColIndex eh a coluna de DESTINO
#       ... SQLEXEC / FormBuscaAuxiliar ...
# O evento dispara DEPOIS de entrar na celula nova e recebe a coluna PARA ONDE o
# usuario foi (ajuda do VFP: "the column into which the user moved"). Ao sair
# da coluna 1 chega 2: o lookup nunca roda, e quando roda valida a linha de
# DESTINO, nao a editada. Sintoma: digita o codigo e nada abre ("a grid nao
# habilita para escolher"). Legado: Valid do TextBox da coluna.
# Conserto (manual): TextBox subclasse com When/Valid embutidos na Column
# (AddObject + CurrentControl + Sparse = .F., regra #18) delegando a um metodo
# PUBLIC do form que le o valor de par_oTxt.Value (o cursor so recebe DEPOIS do
# Valid) e devolve nele o codigo escolhido. BINDEVENT em Valid de TextBox de
# Column nao eh confiavel - ver TextBoxGridLookup.prg.
# NAO acusa AfterRowColChange sem filtro de coluna: carregar detalhe da linha
# corrente (mestre-detalhe) eh o uso CERTO do evento. Calibracao 2026-10-07 nos
# forms: 12 handlers de AfterRowColChange fazem SQL/picker; so 1 filtra coluna
# (FormLpr.GradeAfterRowColChange - mesmo defeito, comentario diz "coluna
# origem"); os outros 11 sao mestre-detalhe legitimos.
# =============================================================================
function Corrigir-AfterRowColChangeValidaCelula {
    param([string[]]$Linhas)

    if ($null -eq $Linhas -or $Linhas.Count -eq 0) { return $Linhas }

    $handlers = @{}
    foreach ($l in $Linhas) {
        $mb = [regex]::Match($l, '(?i)BINDEVENT\s*\([^,]+,\s*"AfterRowColChange"\s*,\s*THIS\s*,\s*"([A-Za-z0-9_]+)"')
        if ($mb.Success) { $handlers[$mb.Groups[1].Value.ToUpper()] = $true }
    }
    if ($handlers.Count -eq 0) { return $Linhas }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mp = [regex]::Match($Linhas[$i], '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?PROCEDURE\s+([A-Za-z0-9_]+)')
        if (-not $mp.Success) { continue }
        $nome = $mp.Groups[1].Value
        if (-not $handlers.ContainsKey($nome.ToUpper())) { continue }

        $fim = $i + 1
        while ($fim -lt $Linhas.Count -and $Linhas[$fim] -notmatch '(?i)^\s*ENDPROC') { $fim++ }
        $corpo = (($Linhas[$i..([Math]::Min($fim, $Linhas.Count - 1))]) | Where-Object { $_ -notmatch '^\s*(\*|&&)' }) -join "`n"

        if ($corpo -notmatch '(?i)\b\w*ColIndex\s*(!=|<>|#|=)\s*\d') { continue }
        if ($corpo -notmatch '(?i)(SQLEXEC|FormBuscaAuxiliar|\.Mostrar\s*\(|\.Show\s*\()') { continue }

        Write-Host "[Pattern #214 WARN] linha $($i + 1): $nome valida celula em AfterRowColChange filtrando coluna" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-214-AFTERROWCOLCHANGE-VALIDA-CELULA" -Linha ($i + 1) -Original ("PROCEDURE " + $nome) -Corrigido "(nao mutado - mover para Valid de TextBox na Column)" -Descricao ("Pattern #214 WARNING: $nome esta ligado a AfterRowColChange, testa o indice da coluna e faz lookup " + "(SQLEXEC/picker). nColIndex eh a coluna de DESTINO: ao sair da coluna validada chega outro indice e o " + "lookup nunca roda; quando roda, valida a linha para onde o usuario foi. Legado: Valid do TextBox da " + "coluna. Conserto: TextBox subclasse com When/Valid na Column (AddObject + CurrentControl + Sparse = .F.) " + "delegando a metodo PUBLIC que le par_oTxt.Value e devolve nele o codigo escolhido. Skill: secao 240. " + "Origem: Erro191 (FormSIGPRLNC).")
    }
    return $Linhas
}

# =============================================================================
# =============================================================================
# Pattern #217 (Erro198, 2026-10-09, FormFap) - AUTO-FIX.
# Handler Validar<Campo> que, ao nao achar o codigo, exibe MsgAviso("...nao
# encontrad...") e APAGA o valor que o usuario digitou. O usuario digita, leva
# o modal e o campo volta vazio: nao consegue preencher NUNCA. O legado nunca
# avisa - o Valid abre o browse e so o ESC limpa (regra #37 / skill secao 244).
#
# Escopo deliberadamente estreito - o Pattern #114 ja trata o caso em que um
# picker vem logo depois (remove mensagem E clear); aqui so existe a mensagem,
# entao ela FICA e some apenas o clear do campo DIGITADO. A descricao continua
# sendo limpa.
#
# Como distinguir campo digitado de campo descricao sem depender do nome: o
# digitado eh LIDO no proprio handler (<ctrl>.Value do lado DIREITO) antes do
# MsgAviso; a descricao eh write-only. Essa regra acertou 64 dos 66 sites do
# sweep; os 2 restantes (handler que recebe o valor por PARAMETRO) nao casam e
# ficam intocados, que eh o comportamento desejado.
# Linha comentada (* ou &&) nunca conta - o texto "MsgAviso" dentro de um
# comentario explicando o anti-padrao gerou o unico falso positivo do sweep.
# =============================================================================
function Corrigir-ClearCampoDigitadoAposMsgAviso {
    param([string[]]$Linhas)

    $resultado = [System.Collections.ArrayList]::new()
    # 1a passada: para cada linha, de qual PROCEDURE ela faz parte
    $inicioProc = @{}
    $cur = 0
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($Linhas[$i] -match '(?i)^\s*(?:PROTECTED\s+|HIDDEN\s+)?(?:PROCEDURE|FUNCTION)\s+[A-Za-z0-9_]+') { $cur = $i }
        $inicioProc[$i] = $cur
    }

    $remover = @{}
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*(\*|&&)') { continue }
        if ($linha -notmatch '(?i)MsgAviso\s*\(') { continue }
        if ($linha -notmatch '(?i)encontrad') { continue }

        # controles LIDOS nesta procedure antes do MsgAviso = campos digitados
        $lidos = @{}
        for ($k = $inicioProc[$i]; $k -lt $i; $k++) {
            if ($Linhas[$k] -match '^\s*(\*|&&)') { continue }
            foreach ($m in [regex]::Matches($Linhas[$k], '([A-Za-z0-9_\.]+)\.Value(?!\s*=[^=])')) {
                $lidos[$m.Groups[1].Value.ToLower()] = $true
            }
        }
        if ($lidos.Count -eq 0) { continue }

        # fim do MsgAviso multi-linha (continuation `;`)
        $fimMsg = $i
        while ($fimMsg -lt ($Linhas.Count - 1) -and $Linhas[$fimMsg] -match ';\s*$') { $fimMsg++ }

        for ($j = $fimMsg + 1; $j -lt [Math]::Min($fimMsg + 10, $Linhas.Count); $j++) {
            if ($Linhas[$j] -match '(?i)^\s*THIS\.(?:AbrirBusca|AbrirLookup)\w+\s*\(') { break }  # caso do #114
            if ($Linhas[$j] -match '(?i)^\s*(ENDIF|ELSE|RETURN|ENDPROC|ENDTRY|CATCH|ENDWITH)\b') { break }
            if ($Linhas[$j] -match '^\s*([A-Za-z0-9_\.]+)\.Value\s*=\s*(""|''''|SPACE\(\s*\d+\s*\)|0)\s*$') {
                $ctrl = $matches[1]
                if ($lidos.ContainsKey($ctrl.ToLower())) { $remover[$j] = $ctrl }
            }
        }
    }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        if ($remover.ContainsKey($i)) {
            Add-Correcao -Tipo "CLEAR-CAMPO-DIGITADO-APOS-MSGAVISO" -Linha ($i + 1) `
                -Original $Linhas[$i].Trim() `
                -Corrigido "(linha removida)" `
                -Descricao ("Pattern #217: MsgAviso(...nao encontrad...) seguido de clear do campo DIGITADO ($($remover[$i])) " +
                            "impede o usuario de preencher - ele digita, leva o modal e o campo volta vazio. O legado nunca " +
                            "avisa e so o ESC limpa (regra #37). A mensagem fica; some so o clear do codigo digitado - a " +
                            "descricao continua sendo limpa. Skill: secao 244. Origem: Erro198 (FormFap).")
            continue
        }
        [void]$resultado.Add($Linhas[$i])
    }

    return $resultado.ToArray()
}

# Pattern #215 (Erro195, 2026-10-08, FormCco) - WARNING, nunca muta.
# Handler ligado a BINDEVENT "KeyPress" que abre o picker (FormBuscaAuxiliar /
# AbrirBusca* / AbrirLookup*) SEM testar par_nKeyCode dispara o dialogo a CADA
# TECLA: digitando 11101, o picker sobe no primeiro "1" e o usuario nao termina
# de digitar o codigo. O legado valida no `Valid` do campo, ou seja ao SAIR.
#
# NAO muta de proposito: trocar o evento automaticamente eh exatamente o que o
# Pattern #74 fazia (LostFocus -> KeyPress) e foi ele quem CRIOU este defeito,
# desfazendo a correcao do code-review da task357 - rebaixado a WARNING em
# 2026-10-06. O evento certo, e se existe um F3 separado, vem do dump do legado.
# A assinatura NAO conta como teste de tecla: declarar par_nKeyCode sem olhar
# para ele foi o que fez a 1a versao do detector dar zero achado.
# Auditoria em lote: automation\VerificarLookupEmKeyPress.ps1. Skill: secao 241.
# =============================================================================
function Corrigir-LookupEmKeyPressSemTecla {
    param([string[]]$Linhas)

    $abrePicker = @{}
    $testaTecla = @{}
    $proc = $null
    foreach ($l in $Linhas) {
        if ($l -match '^\s*(?:PROTECTED\s+|HIDDEN\s+)?PROCEDURE\s+(\w+)') {
            $proc = $Matches[1].ToUpper()
            continue
        }
        if (-not $proc) { continue }
        if ($l -match '^\s*(\*|&&)') { continue }
        if ($l -match '^\s*L?PARAMETERS\b') { continue }

        if ($l -match '\bINLIST\s*\(\s*par_nKeyCode' -or
            $l -match '\b(?:par_n)?[Kk]ey[Cc]ode\s*(?:==|=|<|>|!=|<>|#)' -or
            $l -match '\bLASTKEY\s*\(') {
            $testaTecla[$proc] = $true
        }
        if ($l -match '(?i)CREATEOBJECT\s*\(\s*"FormBuscaAuxiliar"' -or
            $l -match '(?i)THIS\.(?:Abrir\w*|\w*Lookup\w*|\w*Busca\w*)\s*\(') {
            $abrePicker[$proc] = $true
        }
    }

    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $linha = $Linhas[$i]
        if ($linha -match '^\s*(\*|&&)') { continue }
        $m = [regex]::Match($linha, '(?i)BINDEVENT\s*\([^,]+,\s*"KeyPress"\s*,\s*[^,]+,\s*"(\w+)"')
        if (-not $m.Success) { continue }

        $nome = $m.Groups[1].Value
        $k    = $nome.ToUpper()
        if (-not $abrePicker[$k]) { continue }
        if ($testaTecla[$k]) { continue }

        $extra = if ($nome -match '(?i)LostFocus$') {
            "O handler eh BATIZADO ${nome}: nome terminando em LostFocus ligado a KeyPress eh a assinatura da mutacao do Pattern #74 antigo - defeito inequivoco. "
        } else {
            "Conferir o dump do legado antes de trocar: Valid -> LostFocus; F3/F4 -> manter KeyPress, mas DENTRO de IF par_nKeyCode = <tecla>. "
        }

        Write-Host "[Pattern #215 WARN] linha $($i + 1): $nome abre picker em KeyPress sem testar tecla" -ForegroundColor Yellow
        Add-Correcao -Tipo "WARN-215-LOOKUP-EM-KEYPRESS-SEM-TECLA" -Linha ($i + 1) -Original $linha.Trim() -Corrigido "(nao mutado - o evento certo vem do dump do legado)" -Descricao ("Pattern #215 WARNING: $nome esta ligado a BINDEVENT `"KeyPress`", abre picker " + "(FormBuscaAuxiliar / AbrirBusca* / AbrirLookup*) e NUNCA testa par_nKeyCode/LASTKEY() - entao o dialogo " + "sobe a CADA TECLA e o usuario nao consegue terminar de digitar o codigo (digitando 11101 o picker abre " + "no primeiro 1). Compila limpo e nenhum gate pega. " + $extra + "Ao trocar para `"LostFocus`", TIRAR " + "(par_nKeyCode, par_nShiftAltCtrl) da assinatura - LostFocus nao passa parametro - e instalar a guarda de " + "reentrancia this_lEmLookup (regra #37): o picker eh MODAL, tira o foco e redispara o proprio LostFocus, " + "e o irmao de F3 chama o MESMO funil. Com RETURN antecipado no corpo, por o corpo num <Nome>Exec() e " + "deixar um wrapper fino liberar a flag - set no topo / clear antes do ENDPROC TRAVA a flag ligada e MATA " + "o lookup. No IRMAO (F3/DblClick) a guarda eh save/restore (loc_lEmLookupAnt), nao set/clear: ele costuma " + "ser o proprio funil chamado de DENTRO do alvo e o clear simples liberaria a flag cedo demais; irmao " + "que delega a THIS.<Alvo>LostFocus() nao pode ligar a flag, senao mata o F3. NAO auto-fixado de proposito: foi o Pattern #74 (LostFocus -> KeyPress), hoje WARNING, que " + "criou este defeito. Auditoria: automation\\VerificarLookupEmKeyPress.ps1. Skill: secao 241. " + "Origem: Erro195 (FormCco; sweep de 47 handlers em 13 forms).")
    }

    return $Linhas
}

# =============================================================================
# Pattern #218 (Erro199, 2026-10-12, FormMtt) - AUTO-FIX no BO / WARNING no form.
# Form que chama de FORA um metodo PROTECTED do BO compila limpo e estoura ao
# gravar com "Property VALIDARDADOS is not found". Medido no VFP9: o PROTECTED
# da classe base PREVALECE sobre o override sem modificador da subclasse, e o
# PROTECTED declarado no proprio BO bloqueia igual. Eram 48 sites em 29 forms.
#
# Duas metades:
# 1) Arquivo *BO.prg: indexa os forms do projeto (cache por execucao), descobre
#    quais metodos de CADA classe do arquivo sao chamados de fora
#    (<var> = CREATEOBJECT("<Classe>") + <var>.<Metodo>( ) e tira o PROTECTED
#    da declaracao. Tirar PROTECTED so AMPLIA o acesso: nenhum caminho que ja
#    funcionava muda, so passa a rodar a chamada que estourava.
# 2) Metodos que a BusinessBase mantem PROTECTED (ExecutarExclusao e os hooks)
#    nao se resolvem no BO - a base continua prevalecendo. Ai eh WARNING, nos
#    dois arquivos: de fora, Excluir() no lugar de ExecutarExclusao(); os hooks
#    rodam sozinhos dentro de Salvar()/Excluir().
# Linha comentada nunca conta. Na base (businessbase.prg, modo SEGURO) o
# pattern nao roda: LimparDados/ValidarDados/RegistrarAuditoria/Inserir/
# Atualizar ja sao PUBLIC desde o Erro199. Skill: secao 246.
# =============================================================================
$script:BaseProtegidos218 = @('executarexclusao', 'antesdegravar', 'depoisdegravar', 'antesdeexcluir',
    'depoisdeexcluir', 'inicializarvalorespadrao', 'obterchaveprimaria', 'exibirfalha')
$script:IndiceChamadasBO218 = $null

function Get-IndiceChamadasExternasBO {
    if ($null -ne $script:IndiceChamadasBO218) { return $script:IndiceChamadasBO218 }
    $indice = @{}
    $dirForms = Join-Path (Get-RaizRepo4c) 'projeto\app\forms'
    if (Test-Path $dirForms) {
        foreach ($arq in Get-ChildItem $dirForms -Recurse -Filter *.prg) {
            $linhasF = Get-Content $arq.FullName
            $mapa = @{}
            foreach ($lf in $linhasF) {
                if ($lf -match '^\s*(\*|&&)') { continue }
                foreach ($m in [regex]::Matches($lf, '(?i)([A-Za-z0-9_\.]+)\s*=\s*CREATEOBJECT\(\s*["'']([A-Za-z0-9_]+)["'']')) {
                    $var = ($m.Groups[1].Value -replace '^(?i)THIS(FORM)?\.', '').ToLower()
                    $mapa[$var] = $m.Groups[2].Value.ToLower()
                }
            }
            if ($mapa.Count -eq 0) { continue }
            for ($i = 0; $i -lt $linhasF.Count; $i++) {
                if ($linhasF[$i] -match '^\s*(\*|&&)') { continue }
                foreach ($m in [regex]::Matches($linhasF[$i], '(?i)(?:THIS(?:FORM)?\.)?([A-Za-z0-9_]+)\.([A-Za-z0-9_]+)\s*\(')) {
                    $var = $m.Groups[1].Value.ToLower()
                    $met = $m.Groups[2].Value.ToLower()
                    if (-not $mapa.ContainsKey($var)) { continue }
                    $cls = $mapa[$var]
                    if (-not $indice.ContainsKey($cls)) { $indice[$cls] = @{} }
                    if (-not $indice[$cls].ContainsKey($met)) { $indice[$cls][$met] = "$($arq.Name):$($i + 1)" }
                }
            }
        }
    }
    $script:IndiceChamadasBO218 = $indice
    return $indice
}

function Corrigir-MetodoProtegidoChamadoDeFora {
    param([string[]]$Linhas, [string]$Arquivo = "")

    $nomeArq = if ($Arquivo) { Split-Path -Leaf $Arquivo } else { "" }

    # --- metade do FORM: hook que so a base protege, chamado de fora -> WARNING
    if ($Arquivo -match '(?i)\\forms\\') {
        for ($i = 0; $i -lt $Linhas.Count; $i++) {
            if ($Linhas[$i] -match '^\s*(\*|&&)') { continue }
            $mm = [regex]::Match($Linhas[$i], '(?i)this_oBusinessObject\.([A-Za-z0-9_]+)\s*\(')
            if (-not $mm.Success) { continue }
            $met = $mm.Groups[1].Value
            if ($script:BaseProtegidos218 -notcontains $met.ToLower()) { continue }
            $sug = if ($met -ieq 'ExecutarExclusao') { 'trocar por Excluir() (PUBLIC)' } else { 'o hook roda sozinho dentro de Salvar()/Excluir() - nao chamar de fora' }
            Write-Host "[Pattern #218 WARN] linha $($i + 1): this_oBusinessObject.$met() eh PROTECTED na BusinessBase" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-218-METODO-PROTEGIDO-BASE" -Linha ($i + 1) -Original $Linhas[$i].Trim() `
                -Corrigido "(nao mutado - $sug)" `
                -Descricao ("Pattern #218 WARNING: $met eh PROTECTED na BusinessBase e o PROTECTED da base prevalece sobre " +
                            "o override do BO - a chamada compila limpo e estoura com 'Property $($met.ToUpper()) is not found'. " +
                            "Skill: secao 246. Origem: Erro199.")
        }
        return $Linhas
    }

    # --- metade do BO: tirar PROTECTED do que os forms chamam de fora
    if ($nomeArq -notlike '*BO.prg') { return $Linhas }
    $indice = Get-IndiceChamadasExternasBO
    if ($indice.Count -eq 0) { return $Linhas }

    $classeAtual = ""
    for ($i = 0; $i -lt $Linhas.Count; $i++) {
        $mc = [regex]::Match($Linhas[$i], '(?i)^\s*DEFINE\s+CLASS\s+([A-Za-z0-9_]+)')
        if ($mc.Success) { $classeAtual = $mc.Groups[1].Value.ToLower(); continue }
        if ($Linhas[$i] -match '(?i)^\s*ENDDEFINE\b') { $classeAtual = ""; continue }
        if (-not $classeAtual -or -not $indice.ContainsKey($classeAtual)) { continue }

        $mp = [regex]::Match($Linhas[$i], '(?i)^(\s*)PROTECTED\s+((?:PROCEDURE|FUNCTION)\s+([A-Za-z0-9_]+).*)$')
        if (-not $mp.Success) { continue }
        $indent = $mp.Groups[1].Value
        $resto  = $mp.Groups[2].Value
        $met    = $mp.Groups[3].Value
        if (-not $indice[$classeAtual].ContainsKey($met.ToLower())) { continue }
        $site = $indice[$classeAtual][$met.ToLower()]

        if ($script:BaseProtegidos218 -contains $met.ToLower()) {
            Write-Host "[Pattern #218 WARN] linha $($i + 1): $met chamado de fora ($site) mas eh PROTECTED na BusinessBase" -ForegroundColor Yellow
            Add-Correcao -Tipo "WARN-218-METODO-PROTEGIDO-BASE" -Linha ($i + 1) -Original $Linhas[$i].Trim() `
                -Corrigido "(nao mutado - corrigir o form em $site)" `
                -Descricao ("Pattern #218 WARNING: $met eh chamado de fora em $site, mas a BusinessBase o mantem PROTECTED " +
                            "e o PROTECTED da base prevalece - tirar daqui nao resolve. ExecutarExclusao -> Excluir(); hooks " +
                            "rodam dentro de Salvar()/Excluir(). Skill: secao 246. Origem: Erro199.")
            continue
        }

        $novo = $indent + $resto
        Add-Correcao -Tipo "METODO-PROTEGIDO-CHAMADO-DE-FORA" -Linha ($i + 1) -Original $Linhas[$i].Trim() `
            -Corrigido $novo.Trim() `
            -Descricao ("Pattern #218: $met eh chamado de fora em $site e estava PROTECTED - a chamada compila limpo e " +
                        "estoura ao gravar com 'Property $($met.ToUpper()) is not found'. Tirar o PROTECTED so amplia o " +
                        "acesso. Skill: secao 246. Origem: Erro199 (FormMtt).")
        $Linhas[$i] = $novo
    }
    return $Linhas
}

function Get-TaskDirDoForm {
    # helper do Pattern #202 - acha a task (a mais recente) que gerou este form,
    # casando o nome do arquivo com form.formClass do analise.json. O mapa custa
    # uma varredura de tasks\*\analise.json, entao fica em cache de sessao.
    param([string]$Arquivo)

    if ($null -eq $script:MapaFormTask) {
        $script:MapaFormTask = @{}
        $raizTasks = Join-Path (Get-RaizRepo4c) "tasks"
        if (Test-Path $raizTasks) {
            foreach ($t in (Get-ChildItem $raizTasks -Directory -ErrorAction SilentlyContinue | Sort-Object Name)) {
                $j = Join-Path $t.FullName 'analise.json'
                if (-not (Test-Path $j)) { continue }
                try { $o = Get-Content $j -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop } catch { continue }
                if ($o.form -and $o.form.formClass) {
                    # ordem crescente: a task MAIS RECENTE sobrescreve
                    $script:MapaFormTask[$o.form.formClass.ToLower()] = $t.FullName
                }
            }
        }
    }

    $chave = [System.IO.Path]::GetFileNameWithoutExtension($Arquivo).ToLower()
    if ($script:MapaFormTask.ContainsKey($chave)) { return $script:MapaFormTask[$chave] }
    return ''
}

function ConvertTo-InteiroOuNulo {
    # helper do Pattern #202 - valor literal inteiro do .prg, ou $null
    param([string]$Valor)
    if ($Valor -match '^-?\d+$') { return [int]$Valor }
    return $null
}

function ConvertTo-TextoCaption {
    # helper do Pattern #202 - resolve '"C" + CHR(243) + "digo :"' -> 'Codigo :'
    # Devolve $null quando a expressao nao eh literal (variavel, funcao, etc).
    param([string]$Expr)
    if ([string]::IsNullOrEmpty($Expr)) { return $null }
    $sb = New-Object System.Text.StringBuilder
    foreach ($p in ($Expr.Trim() -split '\s*\+\s*')) {
        if     ($p -match '^"([^"]*)"$')            { [void]$sb.Append($matches[1]) }
        elseif ($p -match "^'([^']*)'$")            { [void]$sb.Append($matches[1]) }
        elseif ($p -match '^CHR\(\s*(\d+)\s*\)$')   { [void]$sb.Append([char][int]$matches[1]) }
        elseif ($p -match '^SPACE\(\s*(\d+)\s*\)$') { [void]$sb.Append(' ' * [int]$matches[1]) }
        else { return $null }
    }
    return $sb.ToString()
}

function ConvertTo-ChaveCaption {
    # helper do Pattern #202 - normaliza o caption para casar migrado x legado
    # (o dump grava os acentos em outra pagina de codigo, entao so A-Z0-9 conta)
    param([string]$Texto)
    if ($null -eq $Texto) { return '' }
    return (($Texto -replace '[^A-Za-z0-9]', '').ToLower())
}

function Invoke-CorrecaoAutomatica {
    param(
        [string]$Arquivo,
        [string]$TaskDir = ""
    )

    Write-Host "=== CORRETOR AUTOMATICO ===" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Arquivo: $Arquivo" -ForegroundColor White
    Write-Host ""

    if (-not (Test-Path $Arquivo)) {
        Write-Host "ERRO: Arquivo nao encontrado: $Arquivo" -ForegroundColor Red
        return $false
    }

    # Cria backup
    $backupFile = $Arquivo + ".bak"
    Copy-Item -Path $Arquivo -Destination $backupFile -Force
    Write-Host "Backup criado: $backupFile" -ForegroundColor Gray

    # LÃª arquivo como bytes para detectar e remover BOM UTF-8
    $bytes = [System.IO.File]::ReadAllBytes($Arquivo)
    $bomRemovido = $false

    # Detecta BOM UTF-8 (EF BB BF = 239 187 191)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        # Remove BOM
        $bytes = $bytes[3..($bytes.Length - 1)]
        $bomRemovido = $true
        Add-Correcao -Tipo "BOM_UTF8" -Linha 1 -Original "(BOM UTF-8: EF BB BF)" -Corrigido "(removido)" -Descricao "BOM UTF-8 removido - VFP9 nao suporta"
        Write-Host "BOM UTF-8 detectado e removido!" -ForegroundColor Yellow
    }

    # Converte bytes para string e depois para linhas
    $conteudo = [System.Text.Encoding]::UTF8.GetString($bytes)
    $linhas = $conteudo -split "`r`n|`n"

    Write-Host "Linhas originais: $($linhas.Count)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Aplicando correcoes..." -ForegroundColor Yellow

    # Aplica correÃ§Ãµes em sequÃªncia
    # =========================================================================
    # MODO SEGURO para arquivos que NAO sao form nem BO
    # =========================================================================
    # A cobertura do sweep foi ampliada (2026-09-10) para classes\*.prg e
    # utils\*.prg, porque ate entao ele so via forms\**\*.prg e classes\*BO.prg:
    # as CLASSES BASE e os UTILITARIOS que todo form usa nunca eram checados, e
    # foi assim que TextBoxGridLookup.prg e ExtratoReduzido.prg ficaram meses
    # sem compilar.
    #
    # Mas rodar os ~198 patterns nesses arquivos eh PERIGOSO: a maioria aplica
    # geometria canonica de form CRUD (Width=1000, cnt_4c_Botoes.Left=542,
    # cmd_4c_Encerrar 75x75) e so 13 tem guard de \classes\. Os patterns #63,
    # #77 e #89 ja corromperam o FormBuscaAuxiliar (Width=374) jogando os botoes
    # do picker para fora do form - o usuario ficou sem como selecionar.
    #
    # Por isso, para esses arquivos roda apenas a lista abaixo: patterns de
    # SINTAXE, que nao dependem de geometria nem de estrutura de form CRUD.
    $ehFormOuBO = $false
    if (-not [string]::IsNullOrEmpty($Arquivo)) {
        $nomeArq = Split-Path -Leaf $Arquivo
        $ehFormOuBO = ($Arquivo -match '(?i)\\forms\\') -or ($nomeArq -like '*BO.prg')
    } else {
        $ehFormOuBO = $true   # sem path, mantem o comportamento antigo
    }

    if (-not $ehFormOuBO) {
        Write-Host "Modo SEGURO (classe base / utilitario): apenas patterns de sintaxe" -ForegroundColor Cyan
        $linhas = Corrigir-ElseIf -Linhas $linhas
        $linhas = Corrigir-IsEmptyParaEmpty -Linhas $linhas
        $linhas = Corrigir-TernarioParaIIF -Linhas $linhas
        $linhas = Corrigir-InlineIfThen -Linhas $linhas
        $linhas = Corrigir-PublicProcedureEmDefineClass -Linhas $linhas
        $linhas = Corrigir-EncodingInvalido -Linhas $linhas
        $linhas = Corrigir-AspasDuplicadasSQL -Linhas $linhas
        $linhas = Corrigir-LocateIn -Linhas $linhas
        $linhas = Corrigir-CountToIn -Linhas $linhas
        $linhas = Corrigir-SelfAssignmentObjeto -Linhas $linhas
        $linhas = Corrigir-TtodEmValorQuePodeSerDate -Linhas $linhas -Arquivo $Arquivo
        # #205 TEM de estar aqui tambem: o bug que o originou estava no
        # start\config.prg, que cai no modo SEGURO - registrado so na lista de
        # forms/BO o pattern nunca rodaria no arquivo que lhe deu origem.
        $linhas = Corrigir-SetPathMultiplasExpressoes -Linhas $linhas -Arquivo $Arquivo
        # #206 tambem nas duas listas: classe base que cria controles (GridBase,
        # FormBuscaAuxiliar, TextBoxGridLookup) faz AddObject igual a form, e uma
        # propriedade inexistente ali derruba TODA tela que usa a classe.
        $linhas = Corrigir-PropriedadeQueAClasseNaoTem -Linhas $linhas -Arquivo $Arquivo
        $linhas = Corrigir-ControlsIndexadoPorNome -Linhas $linhas -Arquivo $Arquivo
        $linhas = Corrigir-FormBuscaAuxiliarSemHandle -Linhas $linhas -Arquivo $Arquivo
        $linhas = Corrigir-SelfDentroDeWith -Linhas $linhas -Arquivo $Arquivo
        # #219 tambem no modo SEGURO: classe base e utilitario tambem fecham cursor
        # (o Erro 1586 derruba qualquer tela que use a classe).
        $linhas = Corrigir-TableRevertSemBuffering -Linhas $linhas -Arquivo $Arquivo
        $linhas = Avisar-SqlExecSobreAliasDeGrid -Linhas $linhas -Arquivo $Arquivo
        $linhas = Avisar-GradeEditavelSemLiberarColuna -Linhas $linhas -Arquivo $Arquivo
    }

    if ($ehFormOuBO) {
    $linhas = Corrigir-ReturnNoTryCatch -Linhas $linhas
    $linhas = Corrigir-InicializarFormDuplicado -Linhas $linhas
    $linhas = Corrigir-ShowModal -Linhas $linhas
    $linhas = Corrigir-ReleaseAposShow -Linhas $linhas
    $linhas = Corrigir-SalvarComParametro -Linhas $linhas
    $linhas = Corrigir-NomePropriedadesBO -Linhas $linhas
    $linhas = Corrigir-AliasComPonto -Linhas $linhas
    $linhas = Corrigir-ValDesnecessario -Linhas $linhas
    $linhas = Corrigir-GridPropriedadesInvalidas -Linhas $linhas
    $linhas = Corrigir-NomeClasseBO -Linhas $linhas -TaskDir $TaskDir
    $linhas = Corrigir-HerancaFormBase -Linhas $linhas
    $linhas = Corrigir-VariavelResultadoSucesso -Linhas $linhas
    $linhas = Corrigir-PageFrameBackColor -Linhas $linhas
    $linhas = Corrigir-PageFrameErasePage -Linhas $linhas
    $linhas = Corrigir-SetAllFontNameColumn -Linhas $linhas
    $linhas = Corrigir-OptionGroupButton -Linhas $linhas
    $linhas = Corrigir-EncodingInvalido -Linhas $linhas
    $linhas = Corrigir-CreateCursorFieldWidth -Linhas $linhas
    $linhas = Corrigir-CarregarListaProtected -Linhas $linhas
    $linhas = Corrigir-PublicProcedureEmDefineClass -Linhas $linhas
    $linhas = Corrigir-PageNameOrdering -Linhas $linhas
    $linhas = Corrigir-TextBoxControlSourceEmColumn -Linhas $linhas
    $linhas = Corrigir-OptionGroupFontName -Linhas $linhas
    $linhas = Corrigir-ElseIf -Linhas $linhas
    $linhas = Corrigir-TernarioParaIIF -Linhas $linhas
    $linhas = Corrigir-LocateIn -Linhas $linhas
    $linhas = Corrigir-ShowWindowAusente -Linhas $linhas
    $linhas = Corrigir-BindEventSemParametros -Linhas $linhas
    $linhas = Corrigir-AspasDuplicadasSQL -Linhas $linhas
    $linhas = Corrigir-SelfAssignmentObjeto -Linhas $linhas
    $linhas = Corrigir-VariaveisLegadasFramework -Linhas $linhas
    $linhas = Corrigir-IsEmptyParaEmpty -Linhas $linhas
    $linhas = Fix-MensagemErroAusente -linhas $linhas
    $linhas = Fix-ReportFormToFile -linhas $linhas
    $linhas = Corrigir-PropriedadesInexistentesControles -Linhas $linhas
    $linhas = Corrigir-BindEventValidParaLostFocus -Linhas $linhas
    $linhas = Corrigir-MessageBoxDireto -Linhas $linhas
    $linhas = Corrigir-Check1ControlSource -Linhas $linhas
    $linhas = Corrigir-AddObjectInvertido -Linhas $linhas
    $linhas = Corrigir-GridCheck1SemAddObject -Linhas $linhas
    $linhas = Corrigir-PageVisible -Linhas $linhas
    $linhas = Corrigir-PageFrameVisibleAusente -Linhas $linhas
    $linhas = Corrigir-InlineIfThen -Linhas $linhas
    $linhas = Corrigir-CountToIn -Linhas $linhas
    $linhas = Corrigir-CheckBoxValueLogico -Linhas $linhas
    $linhas = Corrigir-CreateObjectVsDefineClass -Linhas $linhas -TaskDir $TaskDir
    $linhas = Corrigir-FormatarGridListaAusente -Linhas $linhas
    $linhas = Corrigir-PropertyAddObjectConflito -Linhas $linhas
    $linhas = Corrigir-AddObjectDuplicado -Linhas $linhas
    $linhas = Corrigir-ContainerVisibleAusente -Linhas $linhas
    $linhas = Corrigir-LparametersNoProcedure -Linhas $linhas
    $linhas = Corrigir-ContainerThemes -Linhas $linhas
    $linhas = Corrigir-MsgConfirmaNumerico -Linhas $linhas
    $linhas = Corrigir-AppendFromSemSelect -Linhas $linhas
    $linhas = Corrigir-GridRecordMarkDeleteMark -Linhas $linhas
    $linhas = Corrigir-BackStyleInexistente -Linhas $linhas
    $linhas = Corrigir-OptionGroupButtonsBackStyle -Linhas $linhas
    $linhas = Corrigir-OptionGroupWidthAcomodaBotoes -Linhas $linhas
    $linhas = Corrigir-PageFrameTabStyle -Linhas $linhas
    $linhas = Corrigir-NovoRegistroSemDodefault -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-ContainerTransparenteComBotoes -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-FormBuscaAuxiliarOrdem -Linhas $linhas
    $linhas = Corrigir-SQLColunasLegadas -Linhas $linhas
    $linhas = Corrigir-NvlBitField -Linhas $linhas
    $linhas = Corrigir-F4KeyCode -Linhas $linhas
    $linhas = Corrigir-ValidandoUIGuard -Linhas $linhas
    $linhas = Corrigir-CursorBitFields -Linhas $linhas
    $linhas = Corrigir-BOParaFormCheckBoxLogico -Linhas $linhas
    $linhas = Corrigir-PropertyBOComValueMutilada -Linhas $linhas
    $linhas = Corrigir-AfterRowColChangeValidaCelula -Linhas $linhas
    $linhas = Corrigir-LookupEmKeyPressSemTecla -Linhas $linhas
    $linhas = Corrigir-ContainerBorderStyle -Linhas $linhas
    $linhas = Corrigir-PageFrameHeightTop29 -Linhas $linhas
    $linhas = Corrigir-ValidarParaValidarDados -Linhas $linhas
    $linhas = Corrigir-IIFNumericoSemComparacao -Linhas $linhas
    $linhas = Corrigir-NumericoPreservaTipo -Linhas $linhas
    $linhas = Corrigir-CheckBoxInitLogico -Linhas $linhas
    $linhas = Corrigir-LostFocusLookupBusca -Linhas $linhas
    $linhas = Corrigir-ALLTRIMCampoNumerico -Linhas $linhas
    $linhas = Corrigir-EncerrarCaptionX -Linhas $linhas
    $linhas = Corrigir-CntBotoesLeft542 -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-PagePictureFrmCadastro -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-HeaderWidthTotal -Linhas $linhas
    $linhas = Corrigir-MostrarErroParaMsgAviso -Linhas $linhas
    $linhas = Corrigir-MostrarAvisoInexistente -Linhas $linhas
    $linhas = Corrigir-SQLExecCursorGuard -Linhas $linhas
    # #219: TABLEREVERT sem guard de buffering (Erro 1586) - roda DEPOIS do #91,
    # para tambem cobrir o guard que ele acabou de injetar.
    $linhas = Corrigir-TableRevertSemBuffering -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-CntSaidaEncerrarCanonico -Linhas $linhas
    $linhas = Corrigir-PageWidthStripMinus60 -Linhas $linhas
    $linhas = Corrigir-BotaoSaidaCanonico -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-GridColumnCountAntesRecordSource -Linhas $linhas
    $linhas = Corrigir-LocPaginaPictureAusente -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-PemstatusCursorParaType -Linhas $linhas
    $linhas = Corrigir-PicturePositionReport -Linhas $linhas
    $linhas = Corrigir-CntSombraGrayColor -Linhas $linhas
    $linhas = Corrigir-LookupKeyPressExpand -Linhas $linhas
    $linhas = Corrigir-InitFormSemDodefault -Linhas $linhas
    $linhas = Corrigir-PictureReportIconesInexistentes -Linhas $linhas
    $linhas = Corrigir-CabecalhoReportAusente -Linhas $linhas
    $linhas = Corrigir-CabecalhoLabelsAutoSize -Linhas $linhas
    $linhas = Corrigir-StandaloneCommandButtonTheme -Linhas $linhas
    $linhas = Corrigir-Buttons3RelatorioEmail -Linhas $linhas
    $linhas = Corrigir-ButtonsReportFontNameComicSans -Linhas $linhas
    $linhas = Corrigir-ButtonsReportWordWrap -Linhas $linhas
    $linhas = Corrigir-GridReportCanonico -Linhas $linhas
    $linhas = Corrigir-StandaloneButtonPictureAusente -Linhas $linhas
    $linhas = Corrigir-SigCdOpeDescrsColuna -Linhas $linhas
    $linhas = Corrigir-IconOnlyButtonDisableRuntime -Linhas $linhas
    $linhas = Corrigir-ContainerBotoesOverlayGrid -Linhas $linhas
    $linhas = Corrigir-OptionButtonValueSpurio -Linhas $linhas
    $linhas = Corrigir-TornarControlesVisiveisSkipRecursivo -Linhas $linhas
    $linhas = Corrigir-fAcessoEmpresa -Linhas $linhas
    $linhas = Corrigir-CommandButtonRecordMarkInvalido -Linhas $linhas
    $linhas = Corrigir-KeyPressGuardLookup -Linhas $linhas
    $linhas = Corrigir-CmgReportButtonsOverflow -Linhas $linhas
    $linhas = Corrigir-MsgAvisoAntesDoPicker -Linhas $linhas
    $linhas = Corrigir-ClearCampoDigitadoAposMsgAviso -Linhas $linhas
    $linhas = Corrigir-SigCdGcrDescrsColuna -Linhas $linhas
    $linhas = Corrigir-ReportFormToPrintTypo -Linhas $linhas
    $linhas = Corrigir-ReportFormSemGuard -Linhas $linhas
    $linhas = Corrigir-SelectLocalVarSemMPrefix -Linhas $linhas
    $linhas = Corrigir-FormatarDataSQLDatetime -Linhas $linhas
    $linhas = Corrigir-MacroMPrefixQuebrado -Linhas $linhas
    $linhas = Corrigir-GridColumnCheckboxSparse -Linhas $linhas
    $linhas = Corrigir-BtnReportGuardEmptyMsgErro -Linhas $linhas
    $linhas = Corrigir-ReportFormConcatInline -Linhas $linhas
    $linhas = Corrigir-ReportFormBareSemPath -Linhas $linhas
    $linhas = Corrigir-SigCdEmpColunasInvalidas -Linhas $linhas
    $linhas = Corrigir-SigCdEmpTextBoxMaxLength -Linhas $linhas
    $linhas = Corrigir-ReportBOCursorDadosDeclarada -Linhas $linhas
    $linhas = Corrigir-IndexOnCollateGeneralWarning -Linhas $linhas
    $linhas = Corrigir-ReportFormLocVarIIFWarning -Linhas $linhas
    $linhas = Corrigir-DestroySemDodefault -Linhas $linhas
    $linhas = Corrigir-GridCheckboxPropsExplicitas -Linhas $linhas
    $linhas = Corrigir-ReportBOCabecalhoAusente -Linhas $linhas
    $linhas = Corrigir-fCarregarCambioNaoPortada -Linhas $linhas
    $linhas = Corrigir-CheckBoxValueDiretoLogicalProp -Linhas $linhas
    $linhas = Corrigir-ValSetDecimalsWrap -Linhas $linhas
    $linhas = Corrigir-ReportVisualizarFallthroughPrepara -Linhas $linhas
    $linhas = Corrigir-FormBuscaAuxiliarWhereConcat -Linhas $linhas
    $linhas = Corrigir-SigCdCliGrclisInvalida -Linhas $linhas
    $linhas = Corrigir-GcCaminhoBasePlusReports -Linhas $linhas
    $linhas = Corrigir-DeadCodeIfFileLocFrx -Linhas $linhas
    $linhas = Corrigir-StrEmColunaCharDoCursor -Linhas $linhas
    $linhas = Corrigir-InputMaskHashEmTextBoxChar -Linhas $linhas
    $linhas = Corrigir-CursorColunaInexistente -Linhas $linhas
    $linhas = Corrigir-SigMvCempsJoinInvalido -Linhas $linhas
    $linhas = Corrigir-PrepararDadosUncondSuccessFlag -Linhas $linhas
    $linhas = Corrigir-ReportPageFrameTopOffsetWarning -Linhas $linhas
    $linhas = Corrigir-ReportPrepararDadosEmptyCursorGuard -Linhas $linhas
    $linhas = Corrigir-RelatorioBaseTrioMetodosAusentes -Linhas $linhas
    $linhas = Corrigir-ReportFormBackColorFlat -Linhas $linhas
    $linhas = Corrigir-CrSigCdPamNaoPopulado -Linhas $linhas
    $linhas = Corrigir-GcCaminhoBasePlusFramework -Linhas $linhas
    $linhas = Corrigir-SigacessPrgNaoCarregado -Linhas $linhas
    $linhas = Corrigir-UsuarPublicNaoDeclarado -Linhas $linhas
    $linhas = Corrigir-BtnCrudSemValidarPreAcao -Linhas $linhas
    $linhas = Corrigir-ValidarPreAcaoFallbackSilencioso -Linhas $linhas
    $linhas = Corrigir-TextBoxSNInputMask -Linhas $linhas
    $linhas = Corrigir-ZapAppendCursorDadosCompartilhado -Linhas $linhas
    $linhas = Corrigir-BOPropertyNaoDeclarada -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-ConfirmarDisabledModoExcluir -Linhas $linhas
    $linhas = Corrigir-FormWidthMenorQueSaida -Linhas $linhas
    $linhas = Corrigir-GridRecordSourceResetSemReconfig -Linhas $linhas
    $linhas = Corrigir-PageFramePaginasWidthHardcoded -Linhas $linhas
    $linhas = Corrigir-BotoesCrudLeftAbsoluto -Linhas $linhas
    $linhas = Corrigir-GridColumnCountEmCarregar -Linhas $linhas
    $linhas = Corrigir-GridEditavelCursorReadOnly -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-GridCheckBoxSemToggleHandlers -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-AddObjectBindEventIncoerente -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-IIFCheckBoxValueNumerico -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-ControlSourceNumericoIndice1Based -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-SucessoSemGravarEListaDistinct -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-PaginaDadosSemCabecalho -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-LabelForeColorBrancoInvisivel -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-ChamadaFuncaoNaoDefinida -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-TabelaInexistenteNoSchema -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-EvaluateAtribuicaoQueNaoAtribui -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-FaixaCabecalhoDepoisDosBotoes -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-TtodEmValorQuePodeSerDate -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-ColumnAddObjectSemCurrentControl -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-MaxLengthCopiadoDoWidth -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-LabelAlignmentSobreControle -Linhas $linhas -Arquivo $Arquivo -TaskDir $TaskDir
    $linhas = Corrigir-FormatMultipleChoicePerdido -Linhas $linhas -Arquivo $Arquivo -TaskDir $TaskDir
    $linhas = Corrigir-FormatInputMaskAusente -Linhas $linhas -Arquivo $Arquivo -TaskDir $TaskDir
    $linhas = Corrigir-PictureArquivoInexistente -Linhas $linhas -Arquivo $Arquivo -TaskDir $TaskDir
    $linhas = Corrigir-SetPathMultiplasExpressoes -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-PropriedadeQueAClasseNaoTem -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-ControlsIndexadoPorNome -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-FormBuscaAuxiliarSemHandle -Linhas $linhas -Arquivo $Arquivo
    $linhas = Corrigir-SelfDentroDeWith -Linhas $linhas -Arquivo $Arquivo
    # #210 so na lista de forms/BO: AjustarBotoesPorModo/AlternarPagina so existem
    # em form CRUD - em classe base/utilitario o pattern nao teria o que casar.
    $linhas = Corrigir-BotoesCrudNaoReabilitadosNaVolta -Linhas $linhas -Arquivo $Arquivo
    $linhas = Avisar-SqlExecSobreAliasDeGrid -Linhas $linhas -Arquivo $Arquivo
    $linhas = Avisar-GradeEditavelSemLiberarColuna -Linhas $linhas -Arquivo $Arquivo
    # #218 so na lista de forms/BO: a base (modo SEGURO) ja eh PUBLIC nos
    # metodos que os forms chamam; o pattern age no *BO.prg e avisa no form.
    $linhas = Corrigir-MetodoProtegidoChamadoDeFora -Linhas $linhas -Arquivo $Arquivo
    # #223 WARNING: Encerrar solto no form com Left = 5 (residuo do #182 pre-Erro501)
    $linhas = Avisar-EncerrarSoltoNoFormEmLeft5 -Linhas $linhas -Arquivo $Arquivo
    # #224 WARNING: TextBox Height <= 18 sem Margin/SpecialEffect=1 (texto corta)
    $linhas = Avisar-TextBoxBaixaSemMargem -Linhas $linhas -Arquivo $Arquivo

    }

    # Salva arquivo corrigido em UTF-8 SEM BOM.
    # - VFP9 nao suporta BOM (por isso removemos no read com bytes[3..])
    # - CP1252 (encoding 1252) NAO preserva chars Unicode como emdash, seta, etc.
    #   O read acima usa UTF8.GetString(), entao write DEVE ser UTF8 para preservar
    #   round-trip. Salvar como CP1252 chars fora do CP1252 viram "?" (data loss).
    #   Bug observado no sweep 2026-08-04: `—` (U+2014) e `→` (U+2192) foram
    #   corrompidos em ~5 arquivos ao serem re-salvos como CP1252.
    $conteudoFinal = $linhas -join "`r`n"
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Arquivo, $conteudoFinal, $utf8NoBom)

    Write-Host ""
    Write-Host "Correcoes aplicadas: $($script:Correcoes.Count)" -ForegroundColor $(if ($script:Correcoes.Count -gt 0) { "Green" } else { "Gray" })
    Write-Host ""

    # Mostra detalhes das correÃ§Ãµes
    if ($script:Correcoes.Count -gt 0) {
        Write-Host "Detalhes:" -ForegroundColor Cyan
        foreach ($correcao in $script:Correcoes) {
            Write-Host "  Linha $($correcao.Linha): [$($correcao.Tipo)]" -ForegroundColor Yellow
            Write-Host "    Original:  $($correcao.Original)" -ForegroundColor Red
            Write-Host "    Corrigido: $($correcao.Corrigido)" -ForegroundColor Green
            Write-Host ""
        }
    }

    return $true
}

function Save-LogCorrecoes {
    param([string]$TaskDir, [string]$Arquivo)

    if ([string]::IsNullOrEmpty($TaskDir)) {
        return
    }

    $logFile = Join-Path $TaskDir "correcoes_$(Split-Path -Leaf $Arquivo).json"

    $log = @{
        arquivo = $Arquivo
        timestamp = Get-Date -Format "yyyy-MM-ddTHH:mm:ss"
        totalCorrecoes = $script:Correcoes.Count
        correcoes = $script:Correcoes
    }

    $log | ConvertTo-Json -Depth 5 | Set-Content -Path $logFile -Encoding UTF8

    Write-Host "Log de correcoes salvo: $logFile" -ForegroundColor Gray
}

#------------------------------------------------------------------------------
# MAIN
#------------------------------------------------------------------------------

# Sem -ArquivoPrg: permite dot-sourcing (`. .\CorretorAutomatico.ps1`) por
# outros scripts que queiram usar apenas as funcoes (ex: sweep chamando
# Corrigir-FwProgressBarStubMembros diretamente).
if ([string]::IsNullOrEmpty($ArquivoPrg)) {
    return
}

try {
    $resultado = Invoke-CorrecaoAutomatica -Arquivo $ArquivoPrg -TaskDir $TaskDir

    if ($resultado) {
        # Salva log se TaskDir fornecido
        if (-not [string]::IsNullOrEmpty($TaskDir)) {
            Save-LogCorrecoes -TaskDir $TaskDir -Arquivo $ArquivoPrg
        }

        Write-Host ""
        Write-Host "=== CORRECAO CONCLUIDA ===" -ForegroundColor Green

        if ($script:Correcoes.Count -eq 0) {
            Write-Host "Nenhuma correcao necessaria." -ForegroundColor Gray
            exit 0
        }
        else {
            Write-Host "$($script:Correcoes.Count) correcao(oes) aplicada(s)." -ForegroundColor Green
            exit 0
        }
    }
    else {
        exit 1
    }
}
catch {
    Write-Host ""
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host $_.ScriptStackTrace -ForegroundColor DarkGray
    exit 1
}
