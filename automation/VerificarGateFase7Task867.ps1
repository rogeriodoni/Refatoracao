# VerificarGateFase7Task867.ps1
#
# Reproduz o bloco `case 7` REAL do OrquestradorMigracao.ps1 (recortado por
# ANCORA do proprio arquivo, nao por copia manual) sem executar o orquestrador -
# dot-source dele DISPARA uma migracao real.
#
# Alvo: SIGRELCL -> FormSIGRELCL (task867), "Relacao de Clientes":
# form de RELATORIO (frmrelatorio) - campos de filtro FLAT + os quatro botoes
# herdados do btnReport (Visualizar / Imprimir / Arquivos Email / Encerrar).
#
# O dump nao tem 'frmcadastro', nao tem 'Grupo_Op', nao tem pcEscolha e nao tem
# '<X>.Click' de Incluir/Alterar/Excluir - nao ha superficie CRUD alguma, logo
# os quatro BtnXxxClick genericos da fase sao insatisfaziveis sem INVENTAR
# botao (viola o PILAR 1) ou criar metodo vazio (proibido pela completude).
#
# nBotoesLegado = 0 pelo motivo DOCUMENTADO no proprio gate: form REPORT herda
# os 4 botoes do frmrelatorio e o SCX nao os declara. Como FormType = REPORT, a
# dispensa de piso zero (Test-LegadoSemBotaoAlgum) NAO se aplica e o piso segue
# em 2 - satisfeito pelos 4 handlers reais (BtnVisualizarClick / BtnImprimirClick
# / BtnExcelClick / BtnCancelarClick), um por botao do btnReport.
#
# SEM controle negativo de orquestrador: a task867 NAO altera o gate - o bloco
# `case 7` do working copy eh identico ao do HEAD, entao as duas copias dariam o
# MESMO veredito e a comparacao nao provaria nada (ver
# feedback_rodar_gate_de_uma_fase_standalone). O controle negativo util aqui eh
# sobre o FORM: rodar com -FormFileArg apontando para um .prg sem nenhum
# PROCEDURE Btn*Click tem de REPROVAR (nHandlers=0 < piso 2).
#
# Veredito esperado (2026-12-14): PASSA com 4 handlers (piso de 2).
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase7Task867.ps1
param(
    [string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$TaskPathArg  = 'C:\4c\tasks\task867',
    [string]$BaseNameArg  = 'SIGRELCL',
    [string]$FormFileArg  = 'C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.prg'
)

$erros = $null
[System.Management.Automation.Language.Parser]::ParseFile($Orquestrador, [ref]$null, [ref]$erros) | Out-Null
if ($erros -and $erros.Count -gt 0) {
    "SINTAXE=FALHA ({0} erro(s))" -f $erros.Count
    exit 2
}
"SINTAXE=OK  ({0})" -f $Orquestrador

$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orquestrador, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    . ([scriptblock]::Create($f.Extent.Text))
}

$linhas = Get-Content $Orquestrador
$ini = -1; $fim = -1
for ($i = 0; $i -lt $linhas.Count; $i++) {
    if ($ini -lt 0 -and $linhas[$i] -match '^\s{8}7\s\{\s*$') { $ini = $i; continue }
    if ($ini -ge 0 -and $linhas[$i] -match '^\s{8}\}\s*$')    { $fim = $i; break }
}
if ($ini -lt 0 -or $fim -lt 0) { "RECORTE=FALHA (case 7 nao localizado)"; exit 2 }
"RECORTE=OK  (linhas {0}..{1})" -f ($ini + 1), ($fim + 1)

$corpo = ($linhas[$ini..$fim] -join "`r`n")

$formFile = $FormFileArg
$TaskPath = $TaskPathArg
$BaseName = $BaseNameArg
$FormType = 'REPORT'
$validado = $false

# Diagnostico independente do bloco: os predicados da familia "evidencia de CRUD"
$dump = Get-Content (Join-Path $TaskPathArg "$($BaseNameArg)_form_codigo_fonte.txt") -Raw
"frmcadastro          = {0}" -f ($dump -match 'frmcadastro')
"Grupo_Op             = {0}" -f ($dump -match 'Grupo_Op')
"nomeCRUD(btn|cmd)    = {0}" -f ($dump -match '(btn|cmd|Command)(Incluir|Alterar|Visualizar)(?![A-Za-z0-9_])')
"pcEscolhaViva        = {0}" -f (Get-ContagemPcEscolhaViva -TextoDump $dump)
"ModoRecebido(e)      = {0}" -f (Test-ModoRecebidoDoChamador -TextoDump $dump)
"SoTesteExistencia    = {0}" -f (Test-PcEscolhaSoEmTesteDeExistencia -TextoDump $dump)
"ModoSoLeitura        = {0}" -f (Test-ModoDecididoComoSoLeitura -TextoDump $dump)
"nBotoesLegado        = {0}" -f (Get-ContagemBotoesLegado -TextoDump $dump)
"SemBotaoAlgum        = {0}" -f (Test-LegadoSemBotaoAlgum -TextoDump $dump)
$prg = Get-Content $FormFileArg -Raw
"nHandlers(Cmd/Btn)   = {0}" -f ([regex]::Matches($prg, 'PROCEDURE\s+(Cmd|Btn)\w*Click')).Count
foreach ($n in @("BtnIncluirClick","BtnAlterarClick","BtnVisualizarClick","BtnExcluirClick")) {
    "  token {0,-20} presente={1}" -f $n, ($prg -match $n)
}

Invoke-Expression "switch (7) {`r`n$corpo`r`n}"

if ($validado) { "VEREDITO=PASSA"; exit 0 }
"VEREDITO=REPROVA"
exit 1
