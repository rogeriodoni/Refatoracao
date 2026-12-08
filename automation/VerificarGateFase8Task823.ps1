<#
.SYNOPSIS
    Roda o gate da Fase 8 do OrquestradorMigracao STANDALONE para
    task823 / SIGCCUSC -> FormSIGCCUSC, e imprime o veredicto.
.DESCRIPTION
    O log tasks\<task>\logs\05_migracao_fase8.log NAO diz o que faltou: ele
    registra a invocacao do Claude CLI, e a mensagem do gate sai no console do
    orquestrador e se perde. Com 18+ ramos de excecao na Fase 8, adivinhar qual
    predicado reprovou custa muito mais que medir.

    Este script replica o `case 8` do switch de Invoke-MigracaoFase SEM
    dot-source do orquestrador (dot-source DISPARA migracao real): carrega
    apenas as DEFINICOES de funcao, via AST, e executa o corpo do case com as
    5 variaveis que ele consome semeadas ($formFile/$conteudo/$TaskPath/
    $BaseName/$FormType).

    Diferente dos VerificarGateFase*.ps1 anteriores, os limites do `case 8`
    sao resolvidos DINAMICAMENTE (nao ha $LinhaInicio/$LinhaFim hardcoded):
    inserir funcao no orquestrador desloca o case e quebraria a ancora fixa.

    Saida util: alem de FALTANTES, o proprio corpo do case imprime QUAL ramo de
    excecao reconheceu o legado - isto eh, o que o gate JA dispensa e que
    portanto NAO se deve inventar no form.
.PARAMETER Orquestrador
    Caminho do OrquestradorMigracao.ps1. Default: o do proprio repo.
.PARAMETER TaskDir
    Pasta da task em tasks\. Default: task823.
.PARAMETER BaseName
    Nome base do SCX legado (prefixo de <BaseName>_form_codigo_fonte.txt).
.PARAMETER FormPath
    Caminho do .prg migrado.
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase8Task823.ps1
.EXAMPLE
    # comparar com o gate de HEAD, para medir regressao de um ramo novo
    git show HEAD:automation/OrquestradorMigracao.ps1 > $env:TEMP\orq_head.ps1
    powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase8Task823.ps1 -Orquestrador $env:TEMP\orq_head.ps1
#>
param(
    [string]$Orquestrador,
    [string]$TaskDir  = 'task823',
    [string]$BaseName = 'SIGCCUSC',
    [string]$FormPath,
    [string]$FormType = 'OPERACIONAL'
)

$ErrorActionPreference = 'Continue'

# $PSScriptRoot fica VAZIO quando o script eh invocado por -File em algumas
# combinacoes de host (ver automation\ValidadorSQLSchema.ps1, mesmo sintoma):
# cair no caminho do proprio arquivo em vez de deixar Split-Path estourar.
$raizScript = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($raizScript)) {
    $raizScript = Split-Path -Parent $MyInvocation.MyCommand.Path
}
$RaizRepo4c = Split-Path -Parent $raizScript

if ([string]::IsNullOrWhiteSpace($Orquestrador)) {
    $Orquestrador = Join-Path $raizScript 'OrquestradorMigracao.ps1'
}
if ([string]::IsNullOrWhiteSpace($FormPath)) {
    $FormPath = Join-Path $RaizRepo4c 'projeto\app\forms\operacionais\FormSIGCCUSC.prg'
}

if (-not (Test-Path $Orquestrador)) { Write-Host "Orquestrador ausente: $Orquestrador" -ForegroundColor Red; exit 2 }
if (-not (Test-Path $FormPath))     { Write-Host "Form ausente: $FormPath"             -ForegroundColor Red; exit 2 }

# ---------------------------------------------------------------------------
# 1. Carrega SO as definicoes de funcao (NUNCA dot-source: dispara migracao)
# ---------------------------------------------------------------------------
$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orquestrador, [ref]$null, [ref]$null)
$funcs = $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)
foreach ($f in $funcs) { . ([scriptblock]::Create($f.Extent.Text)) }

# ---------------------------------------------------------------------------
# 2. Recorta o corpo do `case 8` por ANCORA, nao por numero de linha
# ---------------------------------------------------------------------------
$linhas = Get-Content $Orquestrador
$idxIni = -1
for ($i = 0; $i -lt $linhas.Count; $i++) {
    if ($linhas[$i] -match '^        8 \{\s*$') { $idxIni = $i; break }
}
if ($idxIni -lt 0) { Write-Host "Nao localizei o 'case 8' do switch." -ForegroundColor Red; exit 2 }

$idxFim = -1
for ($i = $idxIni + 1; $i -lt $linhas.Count; $i++) {
    if ($linhas[$i] -match '^        \}\s*$') { $idxFim = $i; break }
}
if ($idxFim -lt 0) { Write-Host "Nao localizei o fecho do 'case 8'." -ForegroundColor Red; exit 2 }

$corpoCase = ($linhas[($idxIni + 1)..($idxFim - 1)]) -join "`n"
Write-Host ("[i] case 8 recortado: linhas {0}..{1} ({2} linhas)" -f ($idxIni + 2), $idxFim, ($idxFim - $idxIni - 1)) -ForegroundColor DarkGray

# ---------------------------------------------------------------------------
# 3. Semeia as 5 variaveis que o corpo consome e executa
# ---------------------------------------------------------------------------
$TaskPath   = Join-Path $RaizRepo4c "tasks\$TaskDir"
$formFile   = $FormPath
$conteudo   = Get-Content $formFile -Raw
$NumeroFase = 8
$validado   = $false
$ClasseForm = [System.IO.Path]::GetFileNameWithoutExtension($formFile)

# DOT-SOURCE do SCRIPTBLOCK (nao do arquivo do orquestrador - esse dispara
# migracao real). Com "&" o bloco roda em escopo FILHO e nem $validado nem
# $metodosFaltantes voltam: o veredicto sai sempre VALIDADO=False com
# FALTANTES=(nenhum), que eh pior que errado - parece uma reprovacao sem causa.
. ([scriptblock]::Create($corpoCase))

Write-Host ""
Write-Host "=================== VEREDICTO FASE 8 ===================" -ForegroundColor Cyan
Write-Host ("  VALIDADO  = " + $validado)
if ($metodosFaltantes -and $metodosFaltantes.Count -gt 0) {
    Write-Host ("  FALTANTES = " + ($metodosFaltantes -join ' | ')) -ForegroundColor Yellow
} else {
    Write-Host "  FALTANTES = (nenhum)" -ForegroundColor Green
}

if ($validado) { exit 0 } else { exit 1 }
