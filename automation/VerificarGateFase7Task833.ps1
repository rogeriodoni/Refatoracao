# VerificarGateFase7Task833.ps1
#
# Reproduz o bloco `case 7` REAL do OrquestradorMigracao.ps1 (recortado por
# ANCORA do proprio arquivo, nao por copia manual) sem executar o orquestrador -
# dot-source dele DISPARA uma migracao real.
#
# Alvo: SIGSUBCP -> FormSigSubCp (task833), "Substituicao de Composicao":
# DIALOGO FILHO modal aberto por uma tela de movimentacao
# ("Lparameters pform, pcpros, pcitem, pnDatSes, pCodTams" + "Set DataSession to
# pnDatSes" + ".ParentForm = pform" + ".ParentForm.Enabled = .f."), que troca o
# material da composicao de UM item do movimento.
#
# O dump nao tem frmcadastro, nao tem Grupo_Op e nao tem nome de botao CRUD. Os
# CINCO botoes do SCX sao cmdCompoInserir/cmdCompoIexcluir (cmdgSubCp, linha da
# grade), btnConfirmar/btnSair (cntBotoes) e btnCadPro.
#
# Sobra UMA evidencia: a contagem viva de pcEscolha (2), que vem de UMA
# atribuicao no Init (".pcEscolha = pform.Op_Escolha") e de UMA leitura no When
# do cmdgSubCp ("Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR')")  - ou seja, o
# modo eh RECEBIDO do chamador, nao decidido aqui. Dispensada pela camada (e) de
# Test-ModoRecebidoDoChamador (2026-12-05): o QUARTO transporte do modo, em que
# a propriedade do objeto chamador tem nome DIFERENTE de 'pcEscolha'. A (c) nao
# alcanca (o lado direito eh uma PROPRIEDADE do parametro, nao o parametro nu) e
# a (d) tambem nao (exige 'pcEscolha' do lado direito).
#
# Controle NEGATIVO obrigatorio (ver feedback_rodar_gate_de_uma_fase_standalone):
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase7Task833.ps1 `
#       -Orquestrador <copia do HEAD>
# HEAD tem de REPROVAR (ModoRecebido=False -> exige os 4 BtnXxxClick) e o working
# copy tem de PASSAR. Se os dois concordarem, o defeito esta no harness.
#
# Veredito esperado (2026-12-05): PASSA com 5 handlers para os 5 botoes do
# legado (nBotoesLegado = 5 -> piso de 2).
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase7Task833.ps1
param(
    [string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$TaskPathArg  = 'C:\4c\tasks\task833',
    [string]$BaseNameArg  = 'SigSubCp',
    [string]$FormFileArg  = 'C:\4c\projeto\app\forms\operacionais\FormSigSubCp.prg'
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
