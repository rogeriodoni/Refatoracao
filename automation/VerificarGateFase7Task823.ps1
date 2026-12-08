# VerificarGateFase7Task823.ps1
#
# Reproduz o bloco `case 7` REAL do OrquestradorMigracao.ps1 (recortado por
# texto do proprio arquivo, nao por copia manual) sem executar o orquestrador -
# dot-source dele DISPARA uma migracao real.
#
# Alvo: SIGCCUSC -> FormSIGCCUSC (task823), "Centros de Custo": DIALOGO FILHO
# aberto pela tela de titulos sobre o titulo corrente ("Lparameters Arquivos,
# ParentForm, pObjPodata" + "Set datasession to Arquivos" + "ThisForm.AntForm =
# ParentForm"), que monta o cursor LOCAL TmpcCust com o rateio e o exibe.
#
# O dump nao tem frmcadastro, nao tem Grupo_Op e nao tem nome de botao CRUD -
# o UNICO botao do SCX e o OK ("Encerrar"), cujo Click e "Thisform.Release" +
# "ParentForm.Enabled = .t.".
#
# Sobrava UMA evidencia: a contagem viva de pcEscolha, que vem de UMA
# atribuicao ("ThisForm.pcEscolha = 'CONSULTAR'", no Init) e de 13 LEITURAS
# ("If ThisForm.pcEscolha $ 'INSERIR_ALTERAR'" e "InList(ThisForm.pcEscolha,
# 'INSERIR','ALTERAR')" nos When/Valid/LostFocus das celulas da grade).
#
# Essa atribuicao caia na camada (a) de Test-ModoRecebidoDoChamador - "o form
# decide o proprio modo, logo NAO e recebido" -> CRUD. O que faltava era olhar
# QUAL valor foi decidido: 'CONSULTAR' e modo de SO LEITURA, entao todas as 13
# leituras sao guardas que NUNCA podem ser verdadeiras (celulas com When = .F.)
# e o form prova o CONTRARIO de CRUD. Confirmam: Get_Obs/Get_Total/Get_TotPrev
# com When devolvendo .F.; ZERO SQLEXEC, ZERO TableUpdate e ZERO mGravaDados em
# 23 metodos (comportamento.json: totalQueries = 0); e UM UNICO 'Insert Into',
# no cursor LOCAL.
#
# Marcado como CRUD, a fase exigia os quatro BtnIncluirClick/BtnAlterarClick/
# BtnVisualizarClick/BtnExcluirClick - insatisfazivel sem INVENTAR botao (viola
# o PILAR 1) ou criar metodo vazio (proibido pela regra de completude), num
# legado que tem UM botao so (piso de 1 handler por Get-ContagemBotoesLegado).
#
# Dispensa: Test-ModoDecididoComoSoLeitura (QUARTA forma de "pcEscolha que NAO
# prova CRUD", irma de Test-ModoRecebidoDoChamador,
# Test-PcEscolhaSoEmTesteDeExistencia e dos descontos de
# Get-ContagemPcEscolhaViva), consultada nos call sites da Fase 7 E da Fase 8.
#
# PRE  (orquestrador sem o helper) = REPROVA (faltam os 4 BtnXxxClick)
# POS  (orquestrador com o helper) = PASSA   (1 handler para 1 botao do legado)
#
# Uso (PRE x POS):
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase7Task823.ps1
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase7Task823.ps1 -Orquestrador C:\tmp\orq_pre_823.ps1
param(
    [string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$TaskPathArg  = 'C:\4c\tasks\task823',
    [string]$BaseNameArg  = 'SIGCCUSC',
    [string]$FormFileArg  = 'C:\4c\projeto\app\forms\operacionais\FormSIGCCUSC.prg'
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
if (Get-Command Test-ModoDecididoComoSoLeitura -ErrorAction SilentlyContinue) {
    "ModoSoLeitura        = {0}" -f (Test-ModoDecididoComoSoLeitura -TextoDump $dump)
} else {
    "ModoSoLeitura        = <helper AUSENTE nesta versao do orquestrador>"
}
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
