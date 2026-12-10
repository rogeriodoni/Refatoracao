# VerificarGateFase6Task841.ps1
# Reproduz, isolado, os predicados do `case 6` do OrquestradorMigracao.ps1 para
# a task841 (SIGCOMM -> FormSigCOMM) e mostra qual termo derruba cada ramo.
#
# Irmao direto de VerificarGateFase5Task841: o legado desta task tem a
# superficie de LISTA num ListBox alimentado por AddItem, e as Fases 4 e 5 ja
# ganharam o ramo "LISTA EM LISTBOX" por essa mesma razao. Cada `case` tem seu
# PROPRIO bloco de predicados, logo a Fase 6 precisa ser medida de novo (ver
# memoria "gate_corrigido_na_fase_nao_vale_para_ela_mesma").
#
# O VEREDITO vem do corpo REAL do `case 6`, recortado por ANCORA e dot-sourceado
# como SCRIPTBLOCK - nunca de conta refeita aqui dentro. Teste de aceitacao do
# proprio harness: rodar com -Orq apontando para uma copia SEM o patch e exigir
# veredicto DIFERENTE; saida igual nos dois significa harness CEGO.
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

Write-Host "=== LADO MIGRADO ===" -ForegroundColor Cyan
$temPaginaDados  = ($conteudo -match "ConfigurarPaginaDados" -and $conteudo -match "BINDEVENT")
$semPageFrame    = ($conteudo -notmatch 'AddObject\(\s*"pgf_4c_')
$temBindEvent    = ($conteudo -match "BINDEVENT")
$temMetodoLookup = ($conteudo -match "PROCEDURE\s+(AbrirLookup|AbrirBusca)\w*")
$temCtrlSource   = ($conteudo -match "\.ControlSource\s*=")
$temValidador    = ($conteudo -match "PROCEDURE\s+Validar\w+")
Write-Host ("temPaginaDados (ConfigurarPaginaDados+BINDEVENT) = {0}" -f $temPaginaDados)
Write-Host ("semPageFrame                                     = {0}" -f $semPageFrame)
Write-Host ("temBindEvent                                     = {0}" -f $temBindEvent)
Write-Host ("temMetodoLookup (AbrirLookup*/AbrirBusca*)       = {0}" -f $temMetodoLookup)
Write-Host ("temCamposFlat (.ControlSource = + Validar*)      = {0}   <- termo que derruba o ramo FLAT" -f ($temCtrlSource -and $temValidador))
Write-Host ("   .ControlSource =                              = {0}" -f $temCtrlSource)
Write-Host ("   PROCEDURE Validar*                            = {0}" -f $temValidador)

Write-Host ""
Write-Host "=== LADO LEGADO (dump) ===" -ForegroundColor Cyan
$padroesLookup = @(
    'fwbusca','mAddColuna','sigacess\s*\(',
    'Acesso(Campos|Contab|Contas|Empresa|Grupos|MovInd|MovMto|Produto|Titulo)\s*\(',
    'FormBuscaAuxiliar'
)
$legadoSemLookup = -not ($padroesLookup | Where-Object { $dump -match $_ })
Write-Host ("legadoSemLookup (requisito PROPRIO da Fase 6)    = {0}" -f $legadoSemLookup)

$temListaNaoEstrita = ($dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
                      ($dump -match '(?i)(pColuna|RecordSource|ControlSource|\bGrade\b|\bgrd)') -or
                      (Test-LegadoAddCursorLigaGrade -TextoDump $dump)
$temCamposLegado = ($dump -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$')
Write-Host ("lista NAO-estrita (DESPACHANTE/EXIBICAO)         = {0}" -f $temListaNaoEstrita)
Write-Host ("campos no legado                                 = {0}" -f $temCamposLegado)
Write-Host ("legadoSemListaNemCampos (DESPACHANTE)            = {0}" -f ((-not $temListaNaoEstrita) -and (-not $temCamposLegado)))
Write-Host ("DialogoExibicao (EXIBICAO)                       = {0}" -f (Test-LegadoDialogoExibicao -TextoDump $dump))
Write-Host ("SomenteLeitura (VISUALIZADOR)                    = {0}" -f (Test-LegadoSomenteLeitura -TextoDump $dump))

$gridOuPf   = $dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$'
$lbLigaList = Test-LegadoListBoxLigaLista       -TextoDump $dump
$tokenGrade = Test-LegadoTokenGradeProprioForm  -TextoDump $dump
$addCursor  = Test-LegadoAddCursorLigaGrade     -TextoDump $dump
$csLigaList = Test-LegadoControlSourceLigaLista -TextoDump $dump
$temListaEstrita = $gridOuPf -or $lbLigaList -or $tokenGrade -or $addCursor -or $csLigaList
Write-Host ""
Write-Host "--- teste ESTRITO de lista (CAPTURA) ---"
Write-Host ("  grid|pageframe             = {0}" -f $gridOuPf)
Write-Host ("  ListBoxLigaLista           = {0}   <- UNICA clausula que acusa" -f $lbLigaList)
Write-Host ("  TokenGradeProprioForm      = {0}" -f $tokenGrade)
Write-Host ("  AddCursorLigaGrade         = {0}" -f $addCursor)
Write-Host ("  ControlSourceLigaLista     = {0}" -f $csLigaList)
Write-Host ("  temListaEstrita            = {0}" -f $temListaEstrita)
Write-Host ("legadoCaptura (CAPTURA)                          = {0}" -f ((-not $temListaEstrita) -and $temCamposLegado))
Write-Host ("OLEControl (ARVORE)                              = {0}" -f ($dump -match '(?im)^\s*BaseClass:\s*olecontrol\s*$'))
Write-Host ("PaginadoSemPaginaDados (PAG NAO-CRUD)            = {0}" -f (Test-LegadoPaginadoSemPaginaDados -TextoDump $dump))

Write-Host ""
Write-Host "=== RAMO NOVO: LISTA EM LISTBOX (Fase 6) ===" -ForegroundColor Cyan
$temListBoxLegado = $dump -match '(?im)^\s*BaseClass:\s*listbox\s*$'
$evidenciaForaLb  = $gridOuPf -or $tokenGrade -or $addCursor -or $csLigaList
$temApiNos        = $dump -match '(?i)(AddPictureNode|ClearNodes|NodeCargo|NodeExpanded|NodeLevel|NodeHeader|\.Nodes\.Add)'
$nCamposEntradaLegado  = ([regex]::Matches($dump, '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|checkbox|optiongroup|optionbutton|spinner)\s*$')).Count
$nCamposEntradaMigrado = ([regex]::Matches($conteudo, 'AddObject\(\s*"[^"]+"\s*,\s*"(TextBox\w*|EditBox\w*|ComboBox\w*|CheckBox\w*|OptionGroup\w*|Spinner\w*)"')).Count
$piso = [math]::Ceiling($nCamposEntradaLegado / 2)
Write-Host ("  ListBox no legado                         = {0}" -f $temListBoxLegado)
Write-Host ("  evidencia de lista FORA do ListBox        = {0}" -f $evidenciaForaLb)
Write-Host ("  API de NOS (territorio ARVORE)            = {0}" -f $temApiNos)
Write-Host ("  campos de ENTRADA no legado (sem ListBox) = {0}" -f $nCamposEntradaLegado)
Write-Host ("  campos de ENTRADA no migrado              = {0}" -f $nCamposEntradaMigrado)
Write-Host ("  piso (metade, teto)                       = {0}" -f $piso)
Write-Host ("  ListBox construido no migrado             = {0}" -f ($conteudo -match 'AddObject\(\s*"[^"]+"\s*,\s*"ListBox\w*"'))
Write-Host ("  InicializarForm                           = {0}" -f ($conteudo -match "InicializarForm"))
Write-Host ("  BINDEVENT                                 = {0}" -f $temBindEvent)
Write-Host ("  PROCEDURE Validar*                        = {0}" -f $temValidador)

# ============================================================================
# VEREDITO: corpo REAL do `case 6`, recortado por ANCORA (numero de linha ROTA
# a cada funcao nova) e dot-sourceado como SCRIPTBLOCK (`.`, nunca `&` - com
# `&` o escopo eh filho e $validado nao volta).
# ============================================================================
$linhasOrq = [regex]::Split($txtOrq, "`r`n|`n")
$iniCase = -1
for ($i = 0; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        6 \{\s*$') { $iniCase = $i; break }
}
if ($iniCase -lt 0) { throw "ancora do case 6 nao encontrada em $Orq" }
$fimCase = -1
for ($i = $iniCase + 1; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        \}\s*$') { $fimCase = $i; break }
}
if ($fimCase -lt 0) { throw "fim do case 6 nao encontrado em $Orq" }

Write-Host ""
Write-Host "=== VEREDITO FASE 6 (corpo REAL do case 6) ===" -ForegroundColor Cyan
Write-Host ("  orquestrador : {0}" -f $Orq)
Write-Host ("  case 6       : linhas {0}..{1} ({2} linhas)" -f ($iniCase + 2), $fimCase, ($fimCase - $iniCase - 1))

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
    Write-Host "  => FASE 6 VALIDADA" -ForegroundColor Green
    exit 0
} else {
    Write-Host "  => FASE 6 REPROVADA" -ForegroundColor Red
    exit 1
}
