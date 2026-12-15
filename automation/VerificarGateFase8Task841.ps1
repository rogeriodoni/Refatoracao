# VerificarGateFase8Task841.ps1
# Reproduz, isolado, os predicados do `case 8` do OrquestradorMigracao.ps1 para
# a task841 (SIGCOMM -> FormSigCOMM) e mostra qual termo derruba cada ramo.
#
# Irmao direto de VerificarGateFase5Task841 / VerificarGateFase6Task841: o
# legado desta task tem a superficie de LISTA num ListBox alimentado por
# AddItem, e as Fases 4, 5 e 6 ja ganharam o ramo "LISTA EM LISTBOX" por essa
# mesma razao. Cada `case` tem seu PROPRIO bloco de predicados, logo a Fase 8
# precisa ser medida de novo (CLAUDE.md #44 / memoria
# "gate_corrigido_na_fase_nao_vale_para_ela_mesma").
#
# O VEREDITO vem do corpo REAL do `case 8`, recortado por ANCORA e
# dot-sourceado como SCRIPTBLOCK - nunca de conta refeita aqui dentro. Os
# predicados impressos abaixo servem SO para mostrar qual termo derruba cada
# ramo. Teste de aceitacao do proprio harness: rodar com -Orq apontando para
# uma copia SEM o patch e exigir veredicto DIFERENTE; saida igual nos dois
# significa harness CEGO.
[CmdletBinding()]
param(
    [string]$Orq       = "C:\4c\automation\OrquestradorMigracao.ps1",
    [string]$TaskPath  = "C:\4c\tasks\task841",
    [string]$BaseName  = "SigCOMM",
    [string]$FormFile  = "C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg",
    [string]$FormType  = "OPERACIONAL",
    [string]$FormClass = "FormSigCOMM",
    [string]$BoClass   = "SigCOMMBO"
)

# Carrega SO as declaracoes `function` do orquestrador - dot-source do ARQUIVO
# inteiro DISPARA migracao real. TODAS as funcoes, nao um subconjunto: o corpo
# do case chama helpers fora de Test-Legado*/Get-Contagem*.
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

$conteudo = Get-Content $FormFile -Raw
$dump     = Get-Content (Join-Path $TaskPath "$($BaseName)_form_codigo_fonte.txt") -Raw

Write-Host "=== LADO LEGADO (dump) - o que derruba os ramos ===" -ForegroundColor Cyan

# $temListaLegadoF8 do `case 8`: o teste de lista que TRES ramos consomem
# (despachante, exibicao e fluxo-unico). Nao conta ListBox alimentado por
# AddItem - eh exatamente o vao desta task.
$listaPorBaseClass = $dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$'
$listaPorToken     = $dump -match '(?i)(AddCursor|pColuna|RecordSource|ControlSource|\bGrade\b|\bgrd)'
$temListaLegadoF8  = $listaPorBaseClass -or $listaPorToken
Write-Host ("  BaseClass grid|pageframe                  = {0}" -f $listaPorBaseClass)
Write-Host ("  token AddCursor/pColuna/RecordSource/...   = {0}" -f $listaPorToken)
Write-Host ("  temListaLegadoF8 (consumido por 3 ramos)   = {0}   <- termo que derruba FLUXO-UNICO" -f $temListaLegadoF8)

# A lista EXISTE - so nao por nenhuma das formas acima. Mesmo predicado que as
# Fases 4, 5 e 6 ja consultam.
$temListBoxLegado = $dump -match '(?im)^\s*BaseClass:\s*listbox\s*$'
$lbLigaLista      = Test-LegadoListBoxLigaLista -TextoDump $dump
Write-Host ("  BaseClass listbox                          = {0}" -f $temListBoxLegado)
Write-Host ("  Test-LegadoListBoxLigaLista (Fases 4/5/6)  = {0}   <- a lista EXISTE, em ListBox" -f $lbLigaLista)

$temCamposLegadoF8 = $dump -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$'
Write-Host ("  campos no legado                           = {0}" -f $temCamposLegadoF8)
Write-Host ("  botoes no legado                           = {0}" -f (Get-ContagemBotoesLegado -TextoDump $dump))
Write-Host ("  Test-LegadoBotaoUnicoSoFecha               = {0}" -f (Test-LegadoBotaoUnicoSoFecha -TextoDump $dump))
Write-Host ("  Test-LegadoSomenteLeitura                  = {0}   <- EditBox digitavel derruba VISUALIZADOR/EXIBICAO" -f (Test-LegadoSomenteLeitura -TextoDump $dump))

Write-Host ""
Write-Host "=== LADO MIGRADO ===" -ForegroundColor Cyan
foreach ($n in @('BtnCancelarClick','FormParaBO','BOParaForm','CarregarLista')) {
    Write-Host ("  {0,-18} presente no .prg = {1}" -f $n, [bool]($conteudo -match $n))
}
Write-Host ("  PROCEDURE Carregar\w*          = {0}" -f [bool]($conteudo -match 'PROCEDURE\s+Carregar\w*'))
Write-Host ("  ListBox construido no migrado  = {0}" -f [bool]($conteudo -match 'AddObject\(\s*"[^"]+"\s*,\s*"ListBox\w*"'))

# ============================================================================
# VEREDITO: corpo REAL do `case 8`, recortado por ANCORA (numero de linha ROTA
# a cada funcao nova) e dot-sourceado como SCRIPTBLOCK (`.`, nunca `&` - com
# `&` o escopo eh filho e $validado nao volta).
# ============================================================================
$linhasOrq = [regex]::Split($txtOrq, "`r`n|`n")
$iniCase = -1
for ($i = 0; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        8 \{\s*$') { $iniCase = $i; break }
}
if ($iniCase -lt 0) { throw "ancora do case 8 nao encontrada em $Orq" }
$fimCase = -1
for ($i = $iniCase + 1; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        \}\s*$') { $fimCase = $i; break }
}
if ($fimCase -lt 0) { throw "fim do case 8 nao encontrado em $Orq" }

Write-Host ""
Write-Host "=== VEREDITO FASE 8 (corpo REAL do case 8) ===" -ForegroundColor Cyan
Write-Host ("  orquestrador : {0}" -f $Orq)
Write-Host ("  case 8       : linhas {0}..{1} ({2} linhas)" -f ($iniCase + 2), $fimCase, ($fimCase - $iniCase - 1))

$formFile         = $FormFile
$formClass        = $FormClass
$boClass          = $BoClass
$validado         = $false
$metodosFaltantes = @()

. ([scriptblock]::Create((($linhasOrq[($iniCase + 1)..($fimCase - 1)]) -join "`r`n")))

$txtFaltantes = if ($metodosFaltantes.Count) { $metodosFaltantes -join " | " } else { "(nenhum)" }
Write-Host ""
Write-Host ("  VALIDADO  = {0}" -f $validado)
Write-Host ("  FALTANTES = {0}" -f $txtFaltantes)

# @() eh FALSY em PowerShell: testar .Count, nunca truthiness do array.
if (($metodosFaltantes.Count -eq 0) -and (-not $validado)) {
    Write-Host ""
    Write-Host "  [i] REPROVA com FALTANTES vazio = nenhum metodo falta no form:" -ForegroundColor Yellow
    Write-Host "      nenhum RAMO reconheceu o layout. Nao inventar metodo/campo" -ForegroundColor Yellow
    Write-Host "      para satisfazer o gate - medir contra o orquestrador do" -ForegroundColor Yellow
    Write-Host "      disco e contra o HEAD antes de tocar no .prg." -ForegroundColor Yellow
}

if ($validado) {
    Write-Host "  => FASE 8 VALIDADA" -ForegroundColor Green
    exit 0
} else {
    Write-Host "  => FASE 8 REPROVADA" -ForegroundColor Red
    exit 1
}
