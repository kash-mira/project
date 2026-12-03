@echo off
rem Double-click this file to start Revision Ready AI on this computer.
rem It opens your web browser. To stop the app, close this window or double-click Stop-Revision-Ready.cmd.
setlocal
cd /d "%~dp0"
title Revision Ready AI
if "%PORT%"=="" set PORT=3310

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo   Node.js is not installed on this computer.
  echo   Install the LTS version from https://nodejs.org and then double-click this file again.
  echo.
  pause
  exit /b 1
)

node -e "const [a,b]=process.versions.node.split('.').map(Number);process.exit(a>22||(a===22&&b>=13)?0:1)" >nul 2>nul
if errorlevel 1 (
  echo.
  echo   Your Node.js is too old. Revision Ready AI needs version 22.13 or newer.
  echo   Install the LTS version from https://nodejs.org and try again.
  echo.
  pause
  exit /b 1
)

if not exist "node_modules\pdfjs-dist" (
  echo   First run: installing the PDF reader. This needs the internet once...
  call npm install --no-audit --no-fund
  if errorlevel 1 (
    echo.
    echo   The install did not work. Check the internet connection and try again.
    echo.
    pause
    exit /b 1
  )
)

if not exist "samples\sample-science-notes.pdf" call npm run make-sample --silent

rem Already running? Then just open it.
node -e "fetch('http://127.0.0.1:%PORT%/api/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))" >nul 2>nul
if not errorlevel 1 (
  echo   Revision Ready AI is already running. Opening it in your browser.
  if not defined RR_NO_BROWSER start "" "http://localhost:%PORT%"
  ping -n 4 127.0.0.1 >nul
  exit /b 0
)

if not defined RR_NO_BROWSER start "" /b cmd /c "ping -n 4 127.0.0.1 >nul & start "" http://localhost:%PORT%"

echo.
echo   Starting Revision Ready AI...
echo   Keep this window open while you use the app. Close it to stop the app.
echo.
node src\server\start.js
echo.
echo   Revision Ready AI has stopped.
pause
