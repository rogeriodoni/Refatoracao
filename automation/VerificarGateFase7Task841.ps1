# VerificarGateFase7Task841.ps1
# Reproduz, isolado, os predicados do `case 7` do OrquestradorMigracao.ps1 para
# a task841 (SIGCOMM -> FormSigCOMM) e mostra qual termo decide cada ramo.
[CmdletBinding()]
param(
    [string]$Orq      = "C:\4c\automation\OrquestradorMigracao.ps1",
    [string]$TaskPath = "C:\4c\tasks\task841",
    [string]$BaseName = "SigCOMM",
    [string]$FormFile = "C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg",
    [string]$FormType = "OPERACIONAL"
)

# Carrega SO as funcoes-helper do orquestrador, sem disparar migracao
# (dot-source do script inteiro executa o corpo).
$txtOrq = Get-Content $Orq -Raw
$rx = [regex]'(?ms)^function\s+[\w-]+\s*\{'
foreach ($m in $rx.Matches($txtOrq)) {
    $i = $m.Index
    $depth = 0
    $fim = -1
    for ($k = $m.Index; $k -lt $txtOrq.Length; $k++) {
        if ($txtOrq[$k] -eq '{') { $depth++ }
        elseif ($txtOrq[$k] -eq '}') { $depth--; if ($depth -eq 0) { $fim = $k; break } }
    }
    if ($fim -gt 0) { Invoke-Expression $txtOrq.Substring($i, $fim - $i + 1) }
}

$conteudo = Get-Content $FormFile -Raw
$dump     = Get-Content (Join-Path $TaskPath "$($BaseName)_form_codigo_fonte.txt") -Raw

$eventosEsperados = @("BtnIncluirClick", "BtnAlterarClick", "BtnVisualizarClick", "BtnExcluirClick")
$eventosFaltantes = @($eventosEsperados | Where-Object { $conteudo -notmatch $_ })
Write-Host "=== LADO MIGRADO ===" -ForegroundColor Cyan
Write-Host ("eventos CRUD faltantes = {0}" -f ($(if ($eventosFaltantes.Count) { $eventosFaltantes -join ', ' } else { '(nenhum)' })))

$temCrudLegado = ($dump -match 'frmcadastro') -or ($dump -match 'Grupo_Op')
Write-Host ""
Write-Host "=== LADO LEGADO (dump) ===" -ForegroundColor Cyan
Write-Host ("match 'frmcadastro'          = {0}" -f ($dump -match 'frmcadastro'))
Write-Host ("match 'Grupo_Op'             = {0}" -f ($dump -match 'Grupo_Op'))
Write-Host ("match btn/cmd(Incluir|Alterar|Visualizar) = {0}" -f ($dump -match '(btn|cmd|Command)(Incluir|Alterar|Visualizar)(?![A-Za-z0-9_])'))
Write-Host ("temCrudLegado                = {0}" -f $temCrudLegado)
Write-Host ("legadoSemCrud                = {0}" -f (-not $temCrudLegado))

$nHandlers     = ([regex]::Matches($conteudo, 'PROCEDURE\s+(Cmd|Btn)\w*Click')).Count
$nBotoesLegado = Get-ContagemBotoesLegado -TextoDump $dump
$minHandlersF7 = 2
if ($nBotoesLegado -eq 1) { $minHandlersF7 = 1 }
if ($nBotoesLegado -eq 0 -and $FormType -eq 'OPERACIONAL' -and (Test-LegadoSemBotaoAlgum -TextoDump $dump)) {
    $minHandlersF7 = 0
}

Write-Host ""
Write-Host "=== PISO DE HANDLERS ===" -ForegroundColor Cyan
Write-Host ("handlers PROCEDURE Cmd*/Btn*Click no form = {0}" -f $nHandlers)
Write-Host ("botoes que o dump PROVA existir           = {0}" -f $nBotoesLegado)
Write-Host ("minHandlersF7                             = {0}" -f $minHandlersF7)

$passa = ($eventosFaltantes.Count -eq 0) -or ((-not $temCrudLegado) -and ($nHandlers -ge $minHandlersF7))
Write-Host ""
if ($passa) {
    Write-Host "GATE FASE 7: PASSA" -ForegroundColor Green
} else {
    Write-Host "GATE FASE 7: REPROVA" -ForegroundColor Red
}
