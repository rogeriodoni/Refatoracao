# VerificarGateFase7Task831.ps1
#
# Reproduz o bloco `case 7` REAL do OrquestradorMigracao.ps1 (recortado por
# ANCORA do proprio arquivo, nao por copia manual) sem executar o orquestrador -
# dot-source dele DISPARA uma migracao real.
#
# Alvo: SIGSERPR -> FormSigSerPr (task831), "Servicos do Produto": DIALOGO FILHO
# aberto pelo Cadastro de Produtos ("LParameters poForm" + "Set DataSession to
# poForm.DataSessionId" + "ThisForm.ParentForm = poForm"), que exibe numa grade
# de 2 colunas os servicos do produto corrente.
#
# O dump nao tem frmcadastro, nao tem Grupo_Op e nao tem nome de botao CRUD - o
# UNICO CommandButton do SCX e o cmdSair ("Encerrar", Cancel = .T.), cujo Click
# e "ThisForm.ParentForm.Enabled = .T." + "ThisForm.Release".
#
# Sobra UMA evidencia: a contagem viva de pcEscolha (3), que vem de UMA
# atribuicao (".pcEscolha = [CONSULTAR]", no Init) e das LEITURAS nos When das
# duas celulas da grade ("InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')").
# Dispensada por Test-ModoDecididoComoSoLeitura: CONSULTAR e modo de SO
# LEITURA, logo os When devolvem SEMPRE .F., as celulas nunca entram em edicao
# e o form prova o CONTRARIO de CRUD. Mesma dispensa que a task823 (SIGCCUSC)
# introduziu - este legado e a quarta instancia da mesma familia.
#
# Veredito esperado (2026-12-05): PASSA com 1 handler (BtnSairClick) para o
# unico botao do legado (nBotoesLegado = 1 -> piso de 1).
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase7Task831.ps1
param(
    [string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$TaskPathArg  = 'C:\4c\tasks\task831',
    [string]$BaseNameArg  = 'SigSerPr',
    [string]$FormFileArg  = 'C:\4c\projeto\app\forms\operacionais\FormSigSerPr.prg'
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
$FormType = 'OPERACIONAL'
$validado = $false

# Diagnostico independente do bloco: os predicados da familia "evidencia de CRUD"
$dump = Get-Content (Join-Path $TaskPathArg "$($BaseNameArg)_form_codigo_fonte.txt") -Raw
"frmcadastro          = {0}" -f ($dump -match 'frmcadastro')
"Grupo_Op             = {0}" -f ($dump -match 'Grupo_Op')
"nomeCRUD(btn|cmd)    = {0}" -f ($dump -match '(btn|cmd|Command)(Incluir|Alterar|Visualizar)(?![A-Za-z0-9_])')
"pcEscolhaViva        = {0}" -f (Get-ContagemPcEscolhaViva -TextoDump $dump)
"ModoRecebido(irma)   = {0}" -f (Test-ModoRecebidoDoChamador -TextoDump $dump)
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
