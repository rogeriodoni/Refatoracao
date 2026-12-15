# Simula o gate da Fase 2 do OrquestradorMigracao.ps1 (linhas ~10443-10595)
$boFile   = 'C:\4c\projeto\app\classes\SigCnTitBO.prg'
$TaskPath = 'C:\4c\tasks\task840'
$BaseName = 'SigCnTit'
$FormType = 'OPERACIONAL'

$validado = $false
if (-not (Test-Path $boFile)) { 'BO NAO ENCONTRADO'; exit 1 }
$conteudo = Get-Content $boFile -Raw

$boSomenteLeitura = $false
$dumpLegadoF2 = Join-Path $TaskPath "$($BaseName)_form_codigo_fonte.txt"
if ($FormType -ne 'REPORT' -and (Test-Path $dumpLegadoF2)) {
    $txtLegadoF2 = Get-Content $dumpLegadoF2 -Raw -ErrorAction SilentlyContinue
    if ($txtLegadoF2) {
        $f2SemTableUpdate = ($txtLegadoF2 -notmatch '(?i)\bTABLEUPDATE\s*\(')
        $f2SemAddCursor   = ($txtLegadoF2 -notmatch '(?i)\.AddCursor\s*\(')
        $f2CursoresLocais = @{}
        foreach ($mc in [regex]::Matches($txtLegadoF2, '(?im)\b(?:Create\s+Cursor|Into\s+Cursor)\s+([A-Za-z_][A-Za-z0-9_]*)')) {
            $f2CursoresLocais[$mc.Groups[1].Value.ToUpper()] = $true
        }
        $f2ReArgCursor = "(?:'([^']+)'|\[([^\]]+)\]|`"([^`"]+)`")"
        $f2PadroesCursor = @(
            "(?i)\.SqlExecute\s*\(\s*(?:[^,()]|\([^()]*\))*,\s*$f2ReArgCursor",
            "(?i)\bSQLEXEC\s*\(\s*(?:[^,()]|\([^()]*\))*,\s*(?:[^,()]|\([^()]*\))*,\s*$f2ReArgCursor",
            "(?i)\.CursorQuery\s*\(\s*(?:'[^']*'|\[[^\]]*\]|`"[^`"]*`")\s*,\s*$f2ReArgCursor"
        )
        foreach ($f2Pad in $f2PadroesCursor) {
            foreach ($mc2 in [regex]::Matches($txtLegadoF2, $f2Pad)) {
                for ($f2i = 1; $f2i -le 3; $f2i++) {
                    $f2Nome = $mc2.Groups[$f2i].Value
                    if ($f2Nome -and $f2Nome.Trim()) { $f2CursoresLocais[$f2Nome.Trim().ToUpper()] = $true; break }
                }
            }
        }
        $f2AlvosLocais = $true
        $f2AlvoRemoto  = ''
        foreach ($mw in [regex]::Matches($txtLegadoF2, '(?im)\b(?:Insert\s+Into|Update|Delete\s+From)\s+([A-Za-z_][A-Za-z0-9_]*)')) {
            if (-not $f2CursoresLocais.ContainsKey($mw.Groups[1].Value.ToUpper())) {
                $f2AlvosLocais = $false; $f2AlvoRemoto = $mw.Groups[1].Value; break
            }
        }
        $f2BoSemEscrita = ($conteudo -notmatch '(?is)SQLEXEC\s*\([^\)]*(INSERT\s+INTO|UPDATE\s+|DELETE\s+FROM)')
        $boSomenteLeitura = $f2SemTableUpdate -and $f2SemAddCursor -and $f2AlvosLocais -and $f2BoSemEscrita

        "  prova(1) sem TABLEUPDATE  : $f2SemTableUpdate"
        "  prova(2) sem .AddCursor(  : $f2SemAddCursor"
        "  prova(3) alvos locais     : $f2AlvosLocais (remoto: '$f2AlvoRemoto')"
        "  prova(4) BO sem escrita   : $f2BoSemEscrita"
        "  => boSomenteLeitura       : $boSomenteLeitura"
    }
}

"  token CarregarDoCursor    : $($conteudo -match 'CarregarDoCursor')"
"  token Inserir             : $($conteudo -match 'Inserir')"
"  token Atualizar           : $($conteudo -match 'Atualizar')"
''
if ($conteudo -match 'CarregarDoCursor' -and (($conteudo -match 'Inserir' -and $conteudo -match 'Atualizar') -or $boSomenteLeitura)) {
    $tamanho = [math]::Round((Get-Item $boFile).Length / 1KB, 2)
    "RESULTADO: FASE 2 APROVADA - BO completado com metodos CRUD ($tamanho KB)"
    $validado = $true
} else {
    'RESULTADO: FASE 2 REPROVADA - faltam metodos CRUD'
}
"validado = $validado"
