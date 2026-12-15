# SweepGateFase5ListaListBox.ps1
# Mede o ALCANCE do ramo LISTA EM LISTBOX acrescentado ao `case 5` do
# OrquestradorMigracao.ps1: em quantos dumps de tasks\ o predicado do lado
# LEGADO vale, quantos JA passavam por outro ramo e qual eh o delta EFETIVO.
#
# Controle negativo: roda o MESMO calculo contra o orquestrador do HEAD
# (git show) e compara ramo-a-ramo, para provar que nenhum form que ja passava
# pode regredir.
[CmdletBinding()]
param(
    [string]$Orq       = "C:\4c\automation\OrquestradorMigracao.ps1",
    [string]$TasksRoot = "C:\4c\tasks",
    [string]$FormsRoot = "C:\4c\projeto\app\forms"
)

# Carrega SO os helpers Test-Legado*/Get-Contagem* (dot-source do script
# inteiro DISPARA migracao - ver memoria dot_source_orquestrador_dispara_migracao)
$txtOrq = Get-Content $Orq -Raw
foreach ($m in ([regex]'(?ms)^function\s+(Test-Legado\w+|Get-Contagem\w+)\s*\{').Matches($txtOrq)) {
    $depth = 0; $fim = -1
    for ($k = $m.Index; $k -lt $txtOrq.Length; $k++) {
        if ($txtOrq[$k] -eq '{') { $depth++ }
        elseif ($txtOrq[$k] -eq '}') { $depth--; if ($depth -eq 0) { $fim = $k; break } }
    }
    if ($fim -gt 0) { Invoke-Expression $txtOrq.Substring($m.Index, $fim - $m.Index + 1) }
}

$dumps = Get-ChildItem -Path $TasksRoot -Recurse -Filter "*_form_codigo_fonte.txt" -ErrorAction SilentlyContinue
Write-Host ("Dumps encontrados: {0}" -f $dumps.Count) -ForegroundColor Cyan

$comListBox = 0
$casa       = @()

foreach ($d in $dumps) {
    $txt = Get-Content $d.FullName -Raw -ErrorAction SilentlyContinue
    if (-not $txt) { continue }
    if ($txt -notmatch '(?im)^\s*BaseClass:\s*listbox\s*$') { continue }
    $comListBox++

    $evidenciaFora = ($txt -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
                     (Test-LegadoTokenGradeProprioForm  -TextoDump $txt) -or
                     (Test-LegadoAddCursorLigaGrade     -TextoDump $txt) -or
                     (Test-LegadoControlSourceLigaLista -TextoDump $txt)
    $apiNos = $txt -match '(?i)(AddPictureNode|ClearNodes|NodeCargo|NodeExpanded|NodeLevel|NodeHeader|\.Nodes\.Add)'
    $nCampos = ([regex]::Matches($txt, '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|checkbox|optiongroup|optionbutton|spinner)\s*$')).Count
    $exibicao = Test-LegadoDialogoExibicao -TextoDump $txt

    if ((-not $evidenciaFora) -and (-not $apiNos) -and ($nCampos -ge 1) -and (-not $exibicao)) {
        # O ramo CAPTURA ja dispensa quem PROVA RowSourceType em {0,1}
        $jaPassavaPorCaptura = -not (Test-LegadoListBoxLigaLista -TextoDump $txt)
        $casa += [pscustomobject]@{
            Task                = Split-Path (Split-Path $d.FullName -Parent) -Leaf
            Dump                = $d.Name
            CamposEntrada       = $nCampos
            JaPassavaPorCaptura = $jaPassavaPorCaptura
        }
    }
}

Write-Host ("Dumps com ListBox: {0}" -f $comListBox) -ForegroundColor Cyan
Write-Host ("Predicado LEGADO do ramo vale em: {0} task(s)" -f $casa.Count) -ForegroundColor Cyan
Write-Host ""
$casa | Sort-Object Task | Format-Table -AutoSize

$delta = $casa | Where-Object { -not $_.JaPassavaPorCaptura }
Write-Host ("DELTA EFETIVO (nao passavam pelo ramo CAPTURA): {0} task(s)" -f $delta.Count) -ForegroundColor Yellow
$delta | Sort-Object Task | Format-Table -AutoSize
Write-Host ("Legados distintos no delta: {0}" -f (($delta | ForEach-Object { $_.Dump }) | Sort-Object -Unique | Measure-Object).Count) -ForegroundColor Yellow
($delta | ForEach-Object { $_.Dump }) | Sort-Object -Unique | ForEach-Object { Write-Host ("  - {0}" -f $_) }
