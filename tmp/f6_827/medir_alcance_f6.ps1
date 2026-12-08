# Alcance do PREDICADO do lado LEGADO do ramo REPORT-SEM-FILTRO da Fase 6:
# sem lista (teste estrito), sem campos de entrada e sem lookup.
param(
    [string]$Orq = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$TasksRoot = 'C:\4c\tasks'
)
$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orq, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    . ([scriptblock]::Create($f.Extent.Text))
}
$padroesLookup = @('fwbusca','mAddColuna','sigacess\s*\(','Acesso(Campos|Contab|Contas|Empresa|Grupos|MovInd|MovMto|Produto|Titulo)\s*\(','FormBuscaAuxiliar')
$hit = @(); $nRep = 0
foreach ($dir in (Get-ChildItem $TasksRoot -Directory | Sort-Object Name)) {
    $af = Join-Path $dir.FullName 'analise.json'
    if (-not (Test-Path $af)) { continue }
    try { $a = Get-Content $af -Raw | ConvertFrom-Json } catch { continue }
    if (-not $a.form -or $a.form.formType -ne 'REPORT') { continue }
    $dump = Join-Path $dir.FullName "$($a.form.baseName)_form_codigo_fonte.txt"
    if (-not (Test-Path $dump)) { continue }
    $nRep++
    $txt = Get-Content $dump -Raw -ErrorAction SilentlyContinue
    if (-not $txt) { continue }
    $lista = ($txt -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
             (Test-LegadoListBoxLigaLista       -TextoDump $txt) -or
             (Test-LegadoTokenGradeProprioForm  -TextoDump $txt) -or
             (Test-LegadoAddCursorLigaGrade     -TextoDump $txt) -or
             (Test-LegadoControlSourceLigaLista -TextoDump $txt)
    $campos = ($txt -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$')
    $semLookup = -not ($padroesLookup | Where-Object { $txt -match $_ })
    if ((-not $lista) -and (-not $campos) -and $semLookup) {
        $hit += [pscustomobject]@{ Task = $dir.Name; Legado = $a.form.baseName; Form = $a.form.formClass }
    }
}
"REPORT_COM_DUMP={0}" -f $nRep
"PREDICADO_VALE_PARA={0} task(s)" -f @($hit).Count
"LEGADOS_DISTINTOS={0}" -f @($hit | Select-Object -ExpandProperty Legado -Unique).Count
$hit | Format-Table -AutoSize | Out-String -Width 160
