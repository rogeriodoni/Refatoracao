$vfp = 'C:\Program Files (x86)\Microsoft Visual FoxPro 9\vfp9.exe'
if (-not (Test-Path $vfp)) { $vfp = (Get-ChildItem 'C:\Program Files*\Microsoft Visual FoxPro 9\vfp9.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).FullName }
"VFP=$vfp"
$p = Start-Process -FilePath $vfp -ArgumentList '-T', 'C:\4c\tmp\f5_827\smoke.prg' -PassThru -WindowStyle Hidden
$null = $p.WaitForExit(120000)
"EXIT=$($p.ExitCode)"
"SAIDA=$(Test-Path 'C:\4c\tmp\f5_827\smoke.txt')"
if (Test-Path 'C:\4c\tmp\f5_827\smoke.txt') { Get-Content 'C:\4c\tmp\f5_827\smoke.txt' -Raw }
