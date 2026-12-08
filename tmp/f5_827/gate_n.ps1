param([int]$Fase, [string]$Orq = 'C:\4c\automation\OrquestradorMigracao.ps1')
$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orq, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    . ([scriptblock]::Create($f.Extent.Text))
}
$linhas = Get-Content $Orq
$ini = -1; $fim = -1
for ($i = 0; $i -lt $linhas.Count; $i++) {
    if ($ini -lt 0 -and $linhas[$i] -match ('^\s{8}' + $Fase + '\s\{\s*$')) { $ini = $i; continue }
    if ($ini -ge 0 -and $linhas[$i] -match '^\s{8}\}\s*$') { $fim = $i; break }
}
if ($ini -lt 0) { "RECORTE=FALHA"; exit 2 }
$corpo = ($linhas[$ini..$fim] -join "`r`n")
$formFile  = 'C:\4c\projeto\app\forms\relatorios\Formsigremre.prg'
$TaskPath  = 'C:\4c\tasks\task827'
$BaseName  = 'sigremre'
$FormType  = 'REPORT'
$formClass = 'Formsigremre'
$boClass   = 'sigremreBO'
$validado  = $false
Invoke-Expression "switch ($Fase) {`r`n$corpo`r`n}"
if ($validado) { "FASE$Fase=PASSA" } else { "FASE$Fase=REPROVA" }
