function Test-LegadoSomenteLeitura {
    param([string]$TextoDump)
    if ([string]::IsNullOrWhiteSpace($TextoDump)) { return $false }
    $linhas = $TextoDump -split "`r?`n"
    $campos   = @{}
    $tipos    = @{}
    $objAtual = ""
    $paiAtual = ""
    foreach ($linha in $linhas) {
        if ($linha -match '^\s*Objeto:') {
            $objAtual = ""
            $paiAtual = ""
            if ($linha -match '^\s*Objeto:\s*(\S+)\s*$') { $objAtual = $matches[1] }
        } elseif ($linha -match '^\s*Parent:\s*(\S+)\s*$') {
            $paiAtual = $matches[1]
        } elseif ($linha -match '^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$') {
            if ($objAtual) {
                $caminho = if ($paiAtual -and $paiAtual -ne '(raiz)') { "$paiAtual.$objAtual" } else { $objAtual }
                $campos[$caminho.ToUpper()] = $false
                $tipos[$caminho.ToUpper()]  = $matches[1].ToLower()
            }
        }
    }
    if ($campos.Count -eq 0) { return $false }
    $somenteLeitura = @{}
    $objProp = ""
    foreach ($linha in $linhas) {
        if ($linha -match '^\*\s*PROPRIEDADES DE:') {
            $objProp = ""
            if ($linha -match '^\*\s*PROPRIEDADES DE:\s*(\S+)\s*$') { $objProp = $matches[1].ToUpper() }
        } elseif ($objProp -and $linha -match '^\s*ReadOnly\s*=\s*\.T\.\s*$') {
            $somenteLeitura[$objProp] = $true
        } elseif ($objProp -and $linha -match '^\s*([\w\.]+)\.ReadOnly\s*=\s*\.T\.\s*$') {
            $somenteLeitura["$objProp.$($matches[1].ToUpper())"] = $true
        } elseif ($objProp -and $linha -match '^\s*Style\s*=\s*2\s*$' -and $tipos[$objProp] -eq 'combobox') {
            $somenteLeitura[$objProp] = $true
        }
    }
    $objMet = ""
    $emWhen = $false
    $corpo  = @()
    foreach ($linha in $linhas) {
        if ($linha -match '^\*\s*OBJETO:\s*(\S+)\s*$') {
            $objMet = $matches[1].ToUpper()
            continue
        }
        if (-not $emWhen) {
            if ($linha -match '^\s*PROCEDURE\s+When\s*$') {
                $emWhen = $true
                $corpo  = @()
            }
            continue
        }
        if ($linha -match '^\s*ENDPROC\s*$') {
            $emWhen = $false
            $uteis = @($corpo | ForEach-Object { $_.Trim() } |
                       Where-Object { $_ -ne '' -and $_ -notmatch '^\*' -and $_ -notmatch '^&&' })
            if ($objMet -and $uteis.Count -eq 1 -and
                $uteis[0] -match '(?i)^Return\s*\(?\s*\.F\.\s*\)?\s*$') {
                $somenteLeitura[$objMet] = $true
            }
        } else {
            $corpo += $linha
        }
    }
    foreach ($caminho in @($campos.Keys)) {
        if ($somenteLeitura[$caminho]) { continue }
        $herdou = $false
        $partes = $caminho -split '\.'
        for ($i = $partes.Count - 2; $i -ge 0; $i--) {
            if ($somenteLeitura[(($partes[0..$i]) -join '.')]) { $herdou = $true; break }
        }
        if (-not $herdou) { return $false }
    }
    return $true
}

function Test-AcaoDoLegadoTemHandler {
    param([string]$TextoDump, [string]$ConteudoForm)
    if ([string]::IsNullOrWhiteSpace($TextoDump))    { return $false }
    if ([string]::IsNullOrWhiteSpace($ConteudoForm)) { return $false }
    $verbosDeSaida = @('sair','saida','saida2','saidas',
                       'encerrar','encerra','fechar','fecha',
                       'cancelar','cancela','retornar','retorna',
                       'voltar','volta','abandonar','ok','x','esc','exit','close')
    $candidatos = New-Object System.Collections.Generic.List[string]
    $botoesPorBaseClass = New-Object System.Collections.Generic.HashSet[string] ([StringComparer]::OrdinalIgnoreCase)
    foreach ($o in [regex]::Matches($TextoDump,
        '(?im)^\s*Objeto:\s*(?<nome>[^\r\n]+?)\s*\r?\n(?:[^\r\n]*\r?\n){0,3}?\s*BaseClass:\s*(?:commandbutton|commandgroup)\s*$')) {
        [void]$botoesPorBaseClass.Add($o.Groups['nome'].Value.Trim())
    }
    $blocos = [regex]::Matches($TextoDump,
        '(?is)\*\s*PROPRIEDADES\s+DE:\s*(?<caminho>[^\r\n]+)\r?\n[-\s]*\r?\n(?<corpo>.*?)(?=\*\s*PROPRIEDADES\s+DE:|\z)')
    foreach ($b in $blocos) {
        $corpo = $b.Groups['corpo'].Value
        $nome = [regex]::Match($corpo, '(?im)^\s*Name\s*=\s*"([^"]+)"').Groups[1].Value
        if ([string]::IsNullOrWhiteSpace($nome)) { continue }
        if (($nome -notmatch '(?i)^(cmd|btn|command|Grupo)') -and
            (-not $botoesPorBaseClass.Contains($nome))) { continue }
        $caption = [regex]::Match($corpo, '(?im)^\s*Caption\s*=\s*"([^"]*)"').Groups[1].Value
        $brutos = [System.Collections.Generic.List[string]]::new()
        [void]$brutos.Add($caption)
        [void]$brutos.Add($nome)
        foreach ($mi in [regex]::Matches($corpo, '(?im)^\s*\w+\.(?:Name|Caption)\s*=\s*"([^"]*)"')) {
            [void]$brutos.Add($mi.Groups[1].Value)
        }
        foreach ($bruto in $brutos) {
            if ([string]::IsNullOrWhiteSpace($bruto)) { continue }
            $limpo = $bruto -replace '\\<', '' -replace '&', ''
            $limpo = $limpo -replace '(?i)^(cmd|btn|command)', ''
            $limpo = $limpo -replace '[^\p{L}]+', ' '
            foreach ($palavra in ($limpo -split '\s+')) {
                if ($palavra.Length -lt 4) { continue }
                if ($verbosDeSaida -contains $palavra.ToLower()) { continue }
                [void]$candidatos.Add($palavra)
            }
        }
    }
    foreach ($verbo in ($candidatos | Select-Object -Unique)) {
        $raiz = $verbo
        if ($raiz.Length -gt 5) { $raiz = $raiz.Substring(0, $raiz.Length - 1) }
        $raizEscapada = [regex]::Escape($raiz)
        if ($ConteudoForm -match "(?im)^\s*(PROTECTED\s+|HIDDEN\s+)?(PROCEDURE|FUNCTION)\s+(?:Btn|Cmd)\w*$raizEscapada\w*Click\b") {
            return $true
        }
    }
    return $false
}

$dump = Get-Content 'C:\4c\tasks\task834\SigAtAcs_form_codigo_fonte.txt' -Raw
$conteudo = Get-Content 'C:\4c\projeto\app\forms\operacionais\FormSigAtAcs.prg' -Raw

$temLista  = ($dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
             ($dump -match '(?i)(AddCursor|pColuna|RecordSource|ControlSource|\bGrade\b|\bgrd)')
$temCampos = ($dump -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$')

$padroesCrud = @('frmcadastro','Grupo_Op','(btn|cmd|Command)(Incluir|Alterar|Visualizar|Excluir)','(Incluir|Alterar|Visualizar|Excluir)\.Click')
$semCrud = -not ($padroesCrud | Where-Object { $dump -match $_ })

$padroesSalvar = @('btnSalvar','btnGravar','PROCEDURE\s+\w*(Salvar|Gravar)\w*\.Click','mGravaDados')
$semSalvar = -not ($padroesSalvar | Where-Object { $dump -match $_ })

$soLeitura = Test-LegadoSomenteLeitura -TextoDump $dump
$temCarregar = ($conteudo -match 'PROCEDURE\s+Carregar\w*')
$acaoHandler = Test-AcaoDoLegadoTemHandler -TextoDump $dump -ConteudoForm $conteudo

Write-Host "temListaLegadoF8        = $temLista"
Write-Host "temCamposLegadoF8       = $temCampos"
Write-Host "semCrudLegadoF8         = $semCrud"
Write-Host "legadoSemSalvar         = $semSalvar"
Write-Host "Test-LegadoSomenteLeitura = $soLeitura   (FALSE => NAO eh visualizador/exibicao)"
Write-Host "migrado tem PROCEDURE Carregar* = $temCarregar"
Write-Host "Test-AcaoDoLegadoTemHandler = $acaoHandler"
Write-Host ""
$fluxoUnico = ($semCrud -and $temLista -and $temCampos -and (-not $soLeitura) -and $temCarregar)
Write-Host "=> legadoFluxoUnicoF8   = $fluxoUnico  (dispensa BtnCancelarClick/FormParaBO/BOParaForm/CarregarLista canonicos)"
Write-Host "=> gate botao de acao   = $(if($acaoHandler){'SATISFEITO via Test-AcaoDoLegadoTemHandler'}else{'FALHA'})"
$nomes = @('BtnCancelarClick','FormParaBO','BOParaForm','CarregarLista')
$faltam = @($nomes | Where-Object { $conteudo -notmatch $_ })
Write-Host "nomes canonicos ausentes no arquivo (antes da dispensa) = $($faltam -join ', ')"
