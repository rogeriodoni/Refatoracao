param([string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1')
$ErrorActionPreference = 'Stop'
$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orquestrador, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    if ($f.Name -eq 'Test-CompletudeCodigo') { . ([scriptblock]::Create($f.Extent.Text)) }
}
$form = 'C:\4c\projeto\app\forms\operacionais\FormSigReLec.prg'
$bo   = 'C:\4c\projeto\app\classes\SigReLecBO.prg'
"FORM = {0}" -f (Test-CompletudeCodigo -FilePath $form -Descricao 'FormSigReLec.prg')
"BO   = {0}" -f (Test-CompletudeCodigo -FilePath $bo   -Descricao 'SigReLecBO.prg')
