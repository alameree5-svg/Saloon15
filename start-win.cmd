@echo off
setlocal EnableDelayedExpansion

REM =============================
REM  Salon 15 - Windows Launcher
REM  - Auto-picks a free port starting at 3000
REM  - Installs deps if needed
REM  - Starts server and opens browser
REM =============================

set "BASEPORT=3000"

REM If user provided PORT, start from it
if not "%PORT%"=="" (
  set /a BASEPORT=%PORT%
)

set "PORTTRY=%BASEPORT%"
:CHECKPORT
for /f "tokens=1,2,3,4,5" %%a in ('netstat -ano ^| findstr /R /C:":%PORTTRY% " ') do (
  REM If any line returned, port is in use
  set "INUSE=1"
)
if defined INUSE (
  set INUSE=
  set /a PORTTRY+=1
  goto CHECKPORT
)

set "PORT=%PORTTRY%"
echo Using PORT %PORT%

REM Ensure Node and npm are available
where node >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Node.js is not installed or not in PATH.
  echo          Please install from https://nodejs.org/ and try again.
  pause
  exit /b 1
)

REM Install dependencies if node_modules missing
if not exist "node_modules" (
  echo Installing dependencies...
  npm install
)

REM Start server and open browser
echo Starting server on http://localhost:%PORT%
start "" "http://localhost:%PORT%"
set "PORT=%PORT%"
npm start
