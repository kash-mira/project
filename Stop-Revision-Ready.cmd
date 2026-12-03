@echo off
rem Double-click this file to stop Revision Ready AI. Your saved progress is kept.
setlocal
title Stop Revision Ready AI
if "%PORT%"=="" set PORT=3310

rem Stops only the Node process that is running Revision Ready AI's own server on this port.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c = Get-NetTCPConnection -LocalPort %PORT% -State Listen -ErrorAction SilentlyContinue | Select-Object -First 1; if (-not $c) { 'Revision Ready AI is not running.'; exit 0 }; $p = Get-CimInstance Win32_Process -Filter ('ProcessId=' + $c.OwningProcess); if ($p.CommandLine -match 'src[\\/]server[\\/]start\.js') { Stop-Process -Id $c.OwningProcess -Force; 'Revision Ready AI has been stopped.' } else { 'Something else is using port %PORT%, so nothing was stopped.' }"
if not defined RR_NO_PAUSE ping -n 4 127.0.0.1 >nul
