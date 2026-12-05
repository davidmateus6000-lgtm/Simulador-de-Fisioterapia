# Abre o simulador. Se houver internet, vai primeiro buscar a versao mais recente ao GitHub.
$d = Split-Path -Parent $MyInvocation.MyCommand.Path
$f = Join-Path $d 'simulador.html'
$tmp = "$f.novo"
try {
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  Invoke-WebRequest -UseBasicParsing -TimeoutSec 10 -Uri 'https://raw.githubusercontent.com/davidmateus6000-lgtm/Simulador-de-Fisioterapia/main/simulador.html' -OutFile $tmp
  if ((Test-Path $tmp) -and ((Get-Item $tmp).Length -gt 100000)) { Move-Item -Force $tmp $f }
} catch { }
if (Test-Path $tmp) { Remove-Item -Force $tmp }
$e = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe' -ErrorAction SilentlyContinue).'(default)'
if (-not $e) { $e = ${env:ProgramFiles(x86)} + '\Microsoft\Edge\Application\msedge.exe' }
$u = 'file:///' + (($f -replace '\\','/') -replace ' ','%20')
Start-Process $e "--app=$u --window-size=1400,950"
