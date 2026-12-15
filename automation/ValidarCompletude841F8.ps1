param([string]$Orquestrador = 'C:\4c\automation\OrquestradorMigracao.ps1')
$ErrorActionPreference = 'Stop'
$ast = [System.Management.Automation.Language.Parser]::ParseFile($Orquestrador, [ref]$null, [ref]$null)
foreach ($f in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] }, $false)) {
    if ($f.Name -eq 'Test-CompletudeCodigo') { . ([scriptblock]::Create($f.Extent.Text)) }
}
$form = 'C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg'
$bo   = 'C:\4c\projeto\app\classes\SigCOMMBO.prg'
"FORM = {0}" -f (Test-CompletudeCodigo -FilePath $form -Descricao 'FormSigCOMM.prg')
"BO   = {0}" -f (Test-CompletudeCodigo -FilePath $bo   -Descricao 'SigCOMMBO.prg')
