# VerificarGateFase5Task841.ps1
# Reproduz, isolado, os predicados do `case 5` do OrquestradorMigracao.ps1 para
# a task841 (SIGCOMM -> FormSigCOMM) e mostra qual termo derruba cada ramo.
[CmdletBinding()]
param(
    [string]$Orq      = "C:\4c\automation\OrquestradorMigracao.ps1",
    [string]$TaskPath = "C:\4c\tasks\task841",
    [string]$BaseName = "SigCOMM",
    [string]$FormFile = "C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg",
    [string]$FormType = "OPERACIONAL"
)

# Carrega SO as funcoes-helper do orquestrador, sem disparar migracao
# (dot-source do script inteiro executa o corpo - ver memoria
# "dot_source_orquestrador_dispara_migracao"). Extrai os blocos `function`.
$txtOrq = Get-Content $Orq -Raw
$rx = [regex]'(?ms)^function\s+[\w-]+\s*\{'   # TODAS as funcoes do orquestrador: o corpo do case 5
# (TODAS as funcoes: declarar funcao nao executa nada, e o corpo do case 5
#  chama helpers fora de Test-Legado*/Get-Contagem*.)
$inicios = $rx.Matches($txtOrq)
foreach ($m in $inicios) {
    $i = $m.Index
    $depth = 0
    $fim = -1
    for ($k = $m.Index; $k -lt $txtOrq.Length; $k++) {
        if ($txtOrq[$k] -eq '{') { $depth++ }
        elseif ($txtOrq[$k] -eq '}') { $depth--; if ($depth -eq 0) { $fim = $k; break } }
    }
    if ($fim -gt 0) {
        $corpo = $txtOrq.Substring($i, $fim - $i + 1)
        Invoke-Expression $corpo
    }
}

$conteudo = Get-Content $FormFile -Raw
$dump     = Get-Content (Join-Path $TaskPath "$($BaseName)_form_codigo_fonte.txt") -Raw

Write-Host "=== LADO MIGRADO ===" -ForegroundColor Cyan
$temPaginaDados = ($conteudo -match "ConfigurarPaginaDados")
$semPageFrame   = ($conteudo -notmatch 'AddObject\(\s*"pgf_4c_')
$temCampos      = ($conteudo -match "\.ControlSource\s*=")
Write-Host ("temPaginaDados (ConfigurarPaginaDados) = {0}" -f $temPaginaDados)
Write-Host ("semPageFrame                           = {0}" -f $semPageFrame)
Write-Host ("temCampos (.ControlSource =)           = {0}   <- termo do ramo FLAT" -f $temCampos)
Write-Host ("temLayoutFlat                          = {0}" -f ($semPageFrame -and $temCampos))

Write-Host ""
Write-Host "=== LADO LEGADO (dump) ===" -ForegroundColor Cyan
$temListaNaoEstrita = ($dump -match '(?im)^\s*BaseClass:\s*(grid|pageframe)\s*$') -or
                      ($dump -match '(?i)(pColuna|RecordSource|ControlSource|\bGrade\b|\bgrd)') -or
                      (Test-LegadoAddCursorLigaGrade -TextoDump $dump)
$temCamposLegado = ($dump -match '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|listbox|checkbox|optiongroup|optionbutton|spinner)\s*$')
Write-Host ("lista NAO-estrita (DESPACHANTE/EXIBICAO) = {0}" -f $temListaNaoEstrita)
Write-Host ("campos no legado                         = {0}" -f $temCamposLegado)
Write-Host ("legadoSemListaNemCampos (DESPACHANTE)    = {0}" -f ((-not $temListaNaoEstrita) -and (-not $temCamposLegado)))
Write-Host ("DialogoExibicao (EXIBICAO)               = {0}" -f (Test-LegadoDialogoExibicao -TextoDump $dump))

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
Write-Host ("legadoCaptura (CAPTURA)                  = {0}" -f ((-not $temListaEstrita) -and $temCamposLegado))

Write-Host ""
Write-Host ("OLEControl (ARVORE)                      = {0}" -f ($dump -match '(?im)^\s*BaseClass:\s*olecontrol\s*$'))
Write-Host ("PaginadoSemPaginaDados (PAG NAO-CRUD)    = {0}" -f (Test-LegadoPaginadoSemPaginaDados -TextoDump $dump))
Write-Host ("FormType                                 = {0}  (REPORT? {1})" -f $FormType, ($FormType -eq "REPORT"))

Write-Host ""
Write-Host "=== RAMO NOVO: LISTA EM LISTBOX ===" -ForegroundColor Cyan
$temListBoxLegado = $dump -match '(?im)^\s*BaseClass:\s*listbox\s*$'
$evidenciaForaLb  = $gridOuPf -or $tokenGrade -or $addCursor -or $csLigaList
$temApiNos        = $dump -match '(?i)(AddPictureNode|ClearNodes|NodeCargo|NodeExpanded|NodeLevel|NodeHeader|\.Nodes\.Add)'
$nCamposEntradaLegado = ([regex]::Matches($dump, '(?im)^\s*BaseClass:\s*(textbox|editbox|combobox|checkbox|optiongroup|optionbutton|spinner)\s*$')).Count
$nCamposEntradaMigrado = ([regex]::Matches($conteudo, 'AddObject\(\s*"[^"]+"\s*,\s*"(TextBox\w*|EditBox\w*|ComboBox\w*|CheckBox\w*|OptionGroup\w*|Spinner\w*)"')).Count
$piso = [math]::Ceiling($nCamposEntradaLegado / 2)
Write-Host ("  ListBox no legado          = {0}" -f $temListBoxLegado)
Write-Host ("  evidencia de lista FORA do ListBox = {0}" -f $evidenciaForaLb)
Write-Host ("  API de NOS (territorio ARVORE)     = {0}" -f $temApiNos)
Write-Host ("  campos de ENTRADA no legado (sem ListBox) = {0}" -f $nCamposEntradaLegado)
Write-Host ("  campos de ENTRADA no migrado             = {0}" -f $nCamposEntradaMigrado)
Write-Host ("  piso (metade, teto)                      = {0}" -f $piso)
Write-Host ("  ListBox construido no migrado            = {0}" -f ($conteudo -match 'AddObject\(\s*"[^"]+"\s*,\s*"ListBox\w*"'))
Write-Host ("  InicializarForm                          = {0}" -f ($conteudo -match "InicializarForm"))

$legadoListaListBoxF5 = $temListBoxLegado -and (-not $evidenciaForaLb) -and (-not $temApiNos) -and
                        ($nCamposEntradaLegado -ge 1) -and (-not (Test-LegadoDialogoExibicao -TextoDump $dump))
$temSuperficieListaListBoxF5 = ($conteudo -match "InicializarForm") -and
                               ($conteudo -match 'AddObject\(\s*"[^"]+"\s*,\s*"ListBox\w*"') -and
                               ($nCamposEntradaMigrado -ge $piso)
$temLayoutListaListBoxF5 = ($FormType -eq "OPERACIONAL") -and $legadoListaListBoxF5 -and $temSuperficieListaListBoxF5

Write-Host ""
Write-Host ("  temLayoutListaListBoxF5 = {0}" -f $temLayoutListaListBoxF5) -ForegroundColor Yellow

# ============================================================================
# VEREDITO: vem do CORPO REAL do `case 5` do orquestrador, NUNCA da conta
# refeita aqui em cima.
#
# Tudo acima desta linha eh REIMPLEMENTACAO local dos predicados, e serve so
# para mostrar QUAL termo derruba cada ramo. Ela nao pode decidir o veredito:
# medido em 2026-12-08 (task841), a versao anterior deste harness calculava
# `$temLayoutListaListBoxF5` com codigo proprio e por isso devolvia o MESMO
# `PASSA` com e sem o patch no orquestrador - o controle negativo exigido por
# [[feedback_gate_corrigido_na_fase_nao_vale_para_ela_mesma]] ("rodar contra o
# HEAD e comparar os dois veredictos") ficava cego, que eh justamente a
# divergencia silenciosa de duas copias da regra (CLAUDE.md #44 item 6).
#
# Recorte do `case` por ANCORA - numero de linha ROTA a cada funcao nova.
# Dot-source do SCRIPTBLOCK (`.`), nunca `&`: com `&` o escopo eh filho e
# `$validado` nao volta, produzindo `VALIDADO=False / FALTANTES=(nenhum)`, que
# parece reprovacao sem causa e manda procurar defeito no form.
# ============================================================================
$linhasOrq = [regex]::Split($txtOrq, "`r`n|`n")
$iniCase = -1
for ($i = 0; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        5 \{\s*$') { $iniCase = $i; break }
}
if ($iniCase -lt 0) { throw "ancora '^        5 \{$' (case 5) nao encontrada em $Orq" }
$fimCase = -1
for ($i = $iniCase + 1; $i -lt $linhasOrq.Count; $i++) {
    if ($linhasOrq[$i] -match '^        \}\s*$') { $fimCase = $i; break }
}
if ($fimCase -lt 0) { throw "fim do case 5 nao encontrado em $Orq" }

Write-Host ""
Write-Host "=== VEREDITO FASE 5 (corpo REAL do case 5) ===" -ForegroundColor Cyan
Write-Host ("  orquestrador : {0}" -f $Orq)
Write-Host ("  case 5       : linhas {0}..{1} ({2} linhas)" -f ($iniCase + 2), $fimCase, ($fimCase - $iniCase - 1))

# Semeia as 5 variaveis que o corpo do case consome.
$formFile         = $FormFile
$validado         = $false
$metodosFaltantes = @()

. ([scriptblock]::Create((($linhasOrq[($iniCase + 1)..($fimCase - 1)]) -join "`r`n")))

$txtFaltantes = if ($metodosFaltantes -and $metodosFaltantes.Count) { $metodosFaltantes -join " | " } else { "(nenhum)" }
Write-Host ""
Write-Host ("  VALIDADO  = {0}" -f $validado)
Write-Host ("  FALTANTES = {0}" -f $txtFaltantes)

# Guarda SEM teste de truthiness em $metodosFaltantes: array vazio (@()) eh
# FALSY em PowerShell, entao `if ($metodosFaltantes -and ...)` nunca entra -
# exatamente no caso que esta mensagem existe para explicar.
if (($metodosFaltantes.Count -eq 0) -and (-not $validado)) {
    Write-Host ""
    Write-Host "  [i] REPROVA com FALTANTES vazio = nenhum metodo falta no form:" -ForegroundColor Yellow
    Write-Host "      nenhum RAMO reconheceu o layout. Nao inventar metodo/campo" -ForegroundColor Yellow
    Write-Host "      para satisfazer o gate - medir contra o orquestrador do" -ForegroundColor Yellow
    Write-Host "      disco e contra o HEAD antes de tocar no .prg." -ForegroundColor Yellow
}

if ($validado) {
    Write-Host "  => FASE 5 VALIDADA" -ForegroundColor Green
    exit 0
} else {
    Write-Host "  => FASE 5 REPROVADA" -ForegroundColor Red
    exit 1
}
