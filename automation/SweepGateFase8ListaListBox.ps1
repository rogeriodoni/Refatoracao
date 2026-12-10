# SweepGateFase8ListaListBox.ps1
# Mede o BLAST RADIUS do termo $temListaListBoxF8 acrescentado ao ramo
# FLUXO-UNICO do `case 8` (LISTA EM LISTBOX - o vao que as Fases 4, 5 e 6 ja
# fecharam e a Fase 8 nao herdava; task841/SIGCOMM).
#
# O termo entra por -or numa condicao que so CONCEDE dispensa, logo eh
# monotono por construcao: nenhum form que passa hoje pode passar a reprovar.
# O que este sweep responde eh QUANTOS dumps o termo alcanca, para o alcance
# ficar auditavel - e quais, para conferencia um a um.
[CmdletBinding()]
param(
    [string]$Orq   = "C:\4c\automation\OrquestradorMigracao.ps1",
    [string]$Tasks = "C:\4c\tasks"
)

# Carrega SO as declaracoes `function` - dot-source do ARQUIVO dispara migracao.
$txtOrq = Get-Content $Orq -Raw
$rx = [regex]'(?ms)^function\s+[\w-]+\s*\{'
foreach ($m in $rx.Matches($txtOrq)) {
    $depth = 0; $fim = -1
    for ($k = $m.Index; $k -lt $txtOrq.Length; $k++) {
        if ($txtOrq[$k] -eq '{') { $depth++ }
        elseif ($txtOrq[$k] -eq '}') { $depth--; if ($depth -eq 0) { $fim = $k; break } }
    }
    if ($fim -gt 0) { Invoke-Expression $txtOrq.Substring($m.Index, $fim - $m.Index + 1) }
}

$dumps = Get-ChildItem -Path $Tasks -Recurse -Filter "*_form_codigo_fonte.txt" -ErrorAction SilentlyContinue
Write-Host ("dumps examinados: {0}" -f $dumps.Count)

$alcanca = @()
foreach ($d in $dumps) {
    $t = Get-Content $d.FullName -Raw -ErrorAction SilentlyContinue
    if (-not $t) { continue }

    # Parte do predicado que depende SO do dump (a clausula do migrado -
    # ListBox reproduzido - varia por form e nao entra no sweep).
    $ok = ($t -match '(?im)^\s*BaseClass:\s*listbox\s*$') -and
          (Test-LegadoListBoxLigaLista -TextoDump $t) -and
          (-not (($t -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
                 (Test-LegadoTokenGradeProprioForm  -TextoDump $t) -or
                 (Test-LegadoAddCursorLigaGrade     -TextoDump $t) -or
                 (Test-LegadoControlSourceLigaLista -TextoDump $t))) -and
          (-not ($t -match '(?i)(AddPictureNode|ClearNodes|NodeCargo|NodeExpanded|NodeLevel|NodeHeader|\.Nodes\.Add)'))

    if ($ok) { $alcanca += ($d.Name -replace '_form_codigo_fonte\.txt$','') }
}

$unicos = @($alcanca | Sort-Object -Unique)
Write-Host ""
Write-Host ("dumps alcancados pelo lado-legado do termo: {0} (bases distintas: {1})" -f $alcanca.Count, $unicos.Count)
$unicos | ForEach-Object { Write-Host ("  " + $_) }
Write-Host ""
Write-Host "NOTA: alcancar o termo NAO significa ganhar a dispensa - o ramo"
Write-Host "FLUXO-UNICO ainda exige sem CRUD, campo editavel real, nao ser"
Write-Host "despachante/exibicao/visualizador, o ListBox reproduzido no migrado"
Write-Host "e um metodo Carregar* alimentando a lista."
