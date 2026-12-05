@echo off
rem Instala o atalho do simulador. Corre uma vez, com esta pasta num sitio fixo.
set "SIMDIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=$env:SIMDIR; $w=New-Object -ComObject WScript.Shell; $l=$w.CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Simulador de fisioterapia.lnk'); $l.TargetPath=(Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'); $l.Arguments='-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File '+[char]34+$d+'Abrir simulador.ps1'+[char]34; $l.IconLocation=$d+'simulador.ico'; $l.WorkingDirectory=$d; $l.Save(); Write-Host 'Atalho criado no ambiente de trabalho.'"
echo.
echo A abrir o simulador (vai buscar a versao mais recente se houver internet)...
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0Abrir simulador.ps1"
pause
