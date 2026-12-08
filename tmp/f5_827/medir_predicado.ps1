$Orq = 'C:\4c\automation\OrquestradorMigracao.ps1'
$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orq, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    . ([scriptblock]::Create($f.Extent.Text))
}
$res = @()
foreach ($dir in (Get-ChildItem 'C:\4c\tasks' -Directory | Sort-Object Name)) {
    $af = Join-Path $dir.FullName 'analise.json'
    if (-not (Test-Path $af)) { continue }
    try { $a = Get-Content $af -Raw | ConvertFrom-Json } catch { continue }
    if (-not $a.form -or $a.form.formType -ne 'REPORT') { continue }
    $dump = Join-Path $dir.FullName "$($a.form.baseName)_form_codigo_fonte.txt"
    if (-not (Test-Path $dump)) { continue }
    $t = Get-Content $dump -Raw
    $lista = ($t -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
             (Test-LegadoListBoxLigaLista -TextoDump $t) -or
             (Test-LegadoTokenGradeProprioForm -TextoDump $t) -or
             (Test-LegadoAddCursorLigaGrade -TextoDump $t) -or
             (Test-LegadoControlSourceLigaLista -TextoDump $t)
    $campos = ($t -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$')
    if ($lista -or $campos) { continue }
    $nomes = @{}
    foreach ($m in [regex]::Matches($t, '(?i)\.(\w+)\.Value\b')) {
        $n = $m.Groups[1].Value
        if ($n -notmatch '^(This|ThisForm)$') { $nomes[$n.ToUpper()] = $true }
    }
    $prg = Get-ChildItem 'C:\4c\projeto\app\forms' -Recurse -Filter "$($a.form.formClass).prg" -ErrorAction SilentlyContinue | Select-Object -First 1
    $nTransf = 0; $temFunil = $false
    if ($prg) {
        $c = Get-Content $prg.FullName -Raw
        $mf = [regex]::Match($c, '(?ism)^\s*(PROTECTED\s+)?PROCEDURE\s+FormParaRelatorio\b.*?^\s*ENDPROC')
        if ($mf.Success) {
            $temFunil = $true
            $p = @{}
            foreach ($mp in [regex]::Matches($mf.Value, '(?i)\.(this_\w+)\s*=[^=]')) { $p[$mp.Groups[1].Value.ToUpper()] = $true }
            $nTransf = $p.Count
        }
    }
    $piso = [math]::Max([math]::Ceiling($nomes.Count / 2), 1)
    $res += [pscustomobject]@{ Task=$dir.Name; Legado=$a.form.baseName; Form=$a.form.formClass
        Filtros=$nomes.Count; Piso=$piso; Transf=$nTransf; Funil=$temFunil
        Paridade=$(if ($nTransf -ge $piso) { 'OK' } else { 'FALTA' })
        TemCfgPagDados=$(if ($prg) { (Get-Content $prg.FullName -Raw) -match 'ConfigurarPaginaDados' } else { 'SEM_PRG' }) }
}
"PREDICADO_CASA={0} tasks / {1} legados distintos" -f @($res).Count, @($res | Select-Object -ExpandProperty Legado -Unique).Count
$res | Format-Table -AutoSize | Out-String -Width 220
