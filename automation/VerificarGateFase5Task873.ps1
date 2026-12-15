# VerificarGateFase5Task873.ps1
# Reproduz, isolado, os predicados do `case 5` do OrquestradorMigracao.ps1 para
# a task873 (sigremef -> Formsigremef, REPORT) - verifica o novo ramo
# "relatorio com filtro proprio" (feedback_gate_fase5_exige_pagina_dados_inexistente,
# familia REPORT).
[CmdletBinding()]
param(
    [string]$Orq      = "C:\4c\automation\OrquestradorMigracao.ps1",
    [string]$TaskPath = "C:\4c\tasks\task873",
    [string]$BaseName = "sigremef",
    [string]$FormFile = "C:\4c\projeto\app\forms\relatorios\Formsigremef.prg",
    [string]$FormType = "REPORT"
)

# Carrega SO as funcoes-helper do orquestrador, sem disparar migracao
# (dot-source do script inteiro executa o corpo).
$txtOrq = Get-Content $Orq -Raw
$rx = [regex]'(?ms)^function\s+[\w-]+\s*\{'
$inicios = $rx.Matches($txtOrq)
foreach ($m in $inicios) {
    $i = $m.Index
    $depth = 0
    $fim = -1
    for ($k = $m.Index; $k -lt $txtOrq.Length; $k++) {
        if ($txtOrq[$k] -eq '{') { $depth++ }
        elseif ($txtOrq[$k] -eq '}') { $depth--; if ($depth -eq 0) { $fim = $k; break } }
    }
    if ($fim -gt 0) {
        $corpo = $txtOrq.Substring($i, $fim - $i + 1)
        Invoke-Expression $corpo
    }
}

$conteudo = Get-Content $FormFile -Raw
$dump     = Get-Content (Join-Path $TaskPath "$($BaseName)_form_codigo_fonte.txt") -Raw

Write-Host "=== RAMO NOVO: REPORT COM FILTRO PROPRIO ===" -ForegroundColor Cyan
$gridOuPf   = $dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$'
$lbLigaList = Test-LegadoListBoxLigaLista       -TextoDump $dump
$tokenGrade = Test-LegadoTokenGradeProprioForm  -TextoDump $dump
$addCursor  = Test-LegadoAddCursorLigaGrade     -TextoDump $dump
$csLigaList = Test-LegadoControlSourceLigaLista -TextoDump $dump
$temListaEstrita = $gridOuPf -or $lbLigaList -or $tokenGrade -or $addCursor -or $csLigaList
$nCamposReportLegado = ([regex]::Matches($dump, '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|checkbox|optiongroup|optionbutton|spinner)\s*$')).Count
$nCamposMigrado = ([regex]::Matches($conteudo, 'AddObject\(\s*"[^"]+"\s*,\s*"(TextBox\w*|EditBox\w*|ComboBox\w*|CheckBox\w*|OptionGroup\w*|OptionButton\w*|Spinner\w*)"')).Count
$piso = [math]::Ceiling($nCamposReportLegado / 2)
Write-Host ("  grid|pageframe no legado   = {0}" -f $gridOuPf)
Write-Host ("  ListBoxLigaLista           = {0}" -f $lbLigaList)
Write-Host ("  TokenGradeProprioForm      = {0}" -f $tokenGrade)
Write-Host ("  AddCursorLigaGrade         = {0}" -f $addCursor)
Write-Host ("  ControlSourceLigaLista     = {0}" -f $csLigaList)
Write-Host ("  temListaEstrita            = {0}" -f $temListaEstrita)
Write-Host ("  campos no legado (textbox/editbox/combobox/checkbox/optiongroup/optionbutton/spinner) = {0}" -f $nCamposReportLegado)
Write-Host ("  campos no migrado (AddObject)                                                          = {0}" -f $nCamposMigrado)
Write-Host ("  piso (metade, teto)                                                                     = {0}" -f $piso)
Write-Host ("  FormType = {0}" -f $FormType)

# ============================================================================
# VEREDITO: vem do CORPO REAL do `case 5` do orquestrador.
# ============================================================================
$linhasOrq = [regex]::Split($txtOrq, "`r`n|`n")
$iniCase = -1
for ($i = 0; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        5 \{\s*$') { $iniCase = $i; break }
}
if ($iniCase -lt 0) { throw "ancora '^        5 \{$' (case 5) nao encontrada em $Orq" }
$fimCase = -1
for ($i = $iniCase + 1; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        \}\s*$') { $fimCase = $i; break }
}
if ($fimCase -lt 0) { throw "fim do case 5 nao encontrado em $Orq" }

Write-Host ""
Write-Host "=== VEREDITO FASE 5 (corpo REAL do case 5) ===" -ForegroundColor Cyan
Write-Host ("  orquestrador : {0}" -f $Orq)
Write-Host ("  case 5       : linhas {0}..{1} ({2} linhas)" -f ($iniCase + 2), $fimCase, ($fimCase - $iniCase - 1))

$formFile         = $FormFile
$validado         = $false
$metodosFaltantes = @()

. ([scriptblock]::Create((($linhasOrq[($iniCase + 1)..($fimCase - 1)]) -join "`r`n")))

$txtFaltantes = if ($metodosFaltantes -and $metodosFaltantes.Count) { $metodosFaltantes -join " | " } else { "(nenhum)" }
Write-Host ""
Write-Host ("  VALIDADO  = {0}" -f $validado)
Write-Host ("  FALTANTES = {0}" -f $txtFaltantes)

if ($validado) {
    Write-Host "  => FASE 5 VALIDADA" -ForegroundColor Green
    exit 0
} else {
    Write-Host "  => FASE 5 REPROVADA" -ForegroundColor Red
    exit 1
}
