# SweepGateFase5RelSemFiltro.ps1
#
# Mede o BLAST RADIUS do ramo REPORT-SEM-FILTRO acrescentado ao `case 5` do
# OrquestradorMigracao.ps1 (task827, SIGREMRE -> Formsigremre): roda o bloco
# `case 5` REAL das DUAS versoes do orquestrador (PRE e POS) para todas as
# tasks de `tasks\` que tenham analise.json, e lista os vereditos que mudam.
#
# Exigencia: so o form da task pode virar REPROVA -> PASSA; qualquer
# PASSA -> REPROVA e regressao.
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File automation\SweepGateFase5RelSemFiltro.ps1 `
#       -OrqPre C:\4c\automation\OrquestradorMigracao.ps1 -OrqPos C:\4c\tmp\f5_827\Orq_novo.ps1
param(
    [string]$OrqPre = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$OrqPos = 'C:\4c\tmp\f5_827\Orq_novo.ps1',
    [string]$TasksRoot = 'C:\4c\tasks',
    [string]$FormsRoot = 'C:\4c\projeto\app\forms',
    [switch]$SomenteReport
)

function Get-CorpoCase5 {
    param([string]$Orq)
    $linhas = Get-Content $Orq
    $ini = -1; $fim = -1
    for ($i = 0; $i -lt $linhas.Count; $i++) {
        if ($ini -lt 0 -and $linhas[$i] -match '^\s{8}5\s\{\s*$') { $ini = $i; continue }
        if ($ini -ge 0 -and $linhas[$i] -match '^\s{8}\}\s*$')    { $fim = $i; break }
    }
    if ($ini -lt 0 -or $fim -lt 0) { throw "case 5 nao localizado em $Orq" }
    return ($linhas[$ini..$fim] -join "`r`n")
}

# Helpers Test-Legado*/Get-Contagem* vem SEMPRE do PRE (sao os mesmos nos dois -
# o patch nao cria helper novo). Dot-source do orquestrador DISPARA migracao:
# extrair so as FunctionDefinitionAst.
$ast = [System.Management.Automation.Language.Parser]::ParseFile($OrqPre, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    . ([scriptblock]::Create($f.Extent.Text))
}

$corpoPre = Get-CorpoCase5 -Orq $OrqPre
$corpoPos = Get-CorpoCase5 -Orq $OrqPos

$resultados = @()
foreach ($dir in (Get-ChildItem $TasksRoot -Directory | Sort-Object Name)) {
    $analiseFile = Join-Path $dir.FullName 'analise.json'
    if (-not (Test-Path $analiseFile)) { continue }
    try { $a = Get-Content $analiseFile -Raw | ConvertFrom-Json } catch { continue }
    if (-not $a.form) { continue }

    $bn = $a.form.baseName
    $fc = $a.form.formClass
    $bc = $a.form.boClass
    $ft = $a.form.formType
    if (-not $bn -or -not $fc -or -not $ft) { continue }
    if ($SomenteReport -and $ft -ne 'REPORT') { continue }
    if (-not (Test-Path (Join-Path $dir.FullName "$($bn)_form_codigo_fonte.txt"))) { continue }

    $prg = Get-ChildItem $FormsRoot -Recurse -Filter "$fc.prg" -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $prg) { continue }

    $script:formFile  = $prg.FullName
    $script:TaskPath  = $dir.FullName
    $script:BaseName  = $bn
    $script:FormType  = $ft
    $script:formClass = $fc
    $script:boClass   = $bc

    $vere = @{}
    foreach ($par in @(@('PRE', $corpoPre), @('POS', $corpoPos))) {
        $validado = $false
        $null = Invoke-Expression "switch (5) {`r`n$($par[1])`r`n}" 6>$null 4>$null 3>$null
        $vere[$par[0]] = $validado
    }

    $resultados += [pscustomobject]@{
        Task = $dir.Name; Form = $fc; Tipo = $ft
        PRE = $(if ($vere['PRE']) { 'PASSA' } else { 'REPROVA' })
        POS = $(if ($vere['POS']) { 'PASSA' } else { 'REPROVA' })
    }
}

"TOTAL_AVALIADO={0}" -f @($resultados).Count
"REPORT_AVALIADO={0}" -f @($resultados | Where-Object { $_.Tipo -eq "REPORT" }).Count
$mudaram = $resultados | Where-Object { $_.PRE -ne $_.POS }
"VEREDITOS_QUE_MUDAM={0}" -f @($mudaram).Count
if ($mudaram) { $mudaram | Format-Table -AutoSize | Out-String -Width 200 }
$regressoes = $mudaram | Where-Object { $_.PRE -eq 'PASSA' }
"REGRESSOES(PASSA->REPROVA)={0}" -f @($regressoes).Count
if ($regressoes) { $regressoes | Format-Table -AutoSize | Out-String -Width 200; exit 1 }
exit 0
