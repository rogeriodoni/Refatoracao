# VerificarGateFase5Task827.ps1
#
# Reproduz o bloco `case 5` REAL do OrquestradorMigracao.ps1 (recortado por
# texto do proprio arquivo, nao por copia manual) sem executar o orquestrador -
# dot-source dele DISPARA uma migracao real.
#
# Alvo: SIGREMRE -> Formsigremre (task827), "Memoria de Calculo de Operacoes":
# frmrelatorio FILHO, aberto por outro form (Init com LParameters _Acesso), cuja
# arvore de objetos no SCX e' SO Dataenvironment + a Form - ZERO TextBox/Label/
# OptionGroup proprio. Todo filtro vem de ThisForm.FormParent.Container1
# (GetcEmp/GetDopes/GetDtI/GetDtF/GetNumes).
#
# O ramo REPORT-SEM-FILTRO que a Fase 4 ganhou em 2026-12-04
# ($temLayoutRelSemFiltro) nunca recebeu call site na Fase 5: todos os 6 ramos
# de excecao do `case 5` exigem $FormType -eq "OPERACIONAL", e para REPORT
# sobra so o ramo PAGINADO, que exige ConfigurarPaginaDados - uma Page2 de
# Dados que este legado nao tem.
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File automation\VerificarGateFase5Task827.ps1
param(
    [string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1',
    [string]$TaskPathArg  = 'C:\4c\tasks\task827',
    [string]$BaseNameArg  = 'sigremre',
    [string]$FormFileArg  = 'C:\4c\projeto\app\forms\relatorios\Formsigremre.prg',
    [string]$FormClassArg = 'Formsigremre',
    [string]$BoClassArg   = 'sigremreBO',
    [string]$FormTypeArg  = 'REPORT'
)

$erros = $null
[System.Management.Automation.Language.Parser]::ParseFile($Orquestrador, [ref]$null, [ref]$erros) | Out-Null
if ($erros -and $erros.Count -gt 0) {
    "SINTAXE=FALHA ({0} erro(s))" -f $erros.Count
    foreach ($e in $erros) { "   {0}" -f $e.Message }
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
    if ($ini -lt 0 -and $linhas[$i] -match '^\s{8}5\s\{\s*$') { $ini = $i; continue }
    if ($ini -ge 0 -and $linhas[$i] -match '^\s{8}\}\s*$')    { $fim = $i; break }
}
if ($ini -lt 0 -or $fim -lt 0) { "RECORTE=FALHA (case 5 nao localizado)"; exit 2 }
"RECORTE=OK  (linhas {0}..{1})" -f ($ini + 1), ($fim + 1)

$corpo = ($linhas[$ini..$fim] -join "`r`n")

$formFile  = $FormFileArg
$TaskPath  = $TaskPathArg
$BaseName  = $BaseNameArg
$FormType  = $FormTypeArg
$formClass = $FormClassArg
$boClass   = $BoClassArg
$validado  = $false

$dump = Get-Content (Join-Path $TaskPathArg "$($BaseNameArg)_form_codigo_fonte.txt") -Raw
"legado: BaseClass grid|pageframe = {0}" -f ($dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$')
"legado: ListBoxLigaLista         = {0}" -f (Test-LegadoListBoxLigaLista       -TextoDump $dump)
"legado: TokenGradeProprioForm    = {0}" -f (Test-LegadoTokenGradeProprioForm  -TextoDump $dump)
"legado: AddCursorLigaGrade       = {0}" -f (Test-LegadoAddCursorLigaGrade     -TextoDump $dump)
"legado: ControlSourceLigaLista   = {0}" -f (Test-LegadoControlSourceLigaLista -TextoDump $dump)
"legado: tem campo de entrada     = {0}" -f ($dump -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$')
$prg = Get-Content $FormFileArg -Raw
"migrado: ConfigurarPaginaDados   = {0}" -f ($prg -match 'ConfigurarPaginaDados')
"migrado: pgf_4c_                 = {0}" -f ($prg -match 'AddObject\(\s*"pgf_4c_')
"migrado: cmd/cmg_4c_             = {0}" -f ($prg -match 'AddObject\(\s*"(cmg_4c_|cmd_4c_)')
"migrado: BtnVisualizarClick      = {0}" -f ($prg -match '(?im)^\s*(PROTECTED\s+)?PROCEDURE\s+\w*Visualizar\w*Click')
"migrado: BtnImprimirClick        = {0}" -f ($prg -match '(?im)^\s*(PROTECTED\s+)?PROCEDURE\s+\w*Imprimir\w*Click')
"migrado: FormParaRelatorio       = {0}" -f ($prg -match '(?im)^\s*(PROTECTED\s+)?PROCEDURE\s+FormParaRelatorio')
"migrado: BO instanciado          = {0}" -f ($prg -match ('CREATEOBJECT\(\s*"' + [regex]::Escape($BoClassArg) + '"'))

Invoke-Expression "switch (5) {`r`n$corpo`r`n}"

if ($validado) { "VEREDITO=PASSA"; exit 0 }
"VEREDITO=REPROVA"
exit 1
