$vfp = 'C:\Program Files (x86)\Microsoft Visual FoxPro 9\vfp9.exe'
Remove-Item 'C:\4c\tmp\f5_827\compila.txt' -ErrorAction SilentlyContinue
$p = Start-Process -FilePath $vfp -ArgumentList '-T', 'C:\4c\tmp\f5_827\compila.prg' -PassThru -WindowStyle Hidden
$null = $p.WaitForExit(180000)
"EXIT=$($p.ExitCode)"
if (Test-Path 'C:\4c\tmp\f5_827\compila.txt') { Get-Content 'C:\4c\tmp\f5_827\compila.txt' -Raw } else { "SAIDA=AUSENTE (nao executou)" }
