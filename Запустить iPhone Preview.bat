@echo off
setlocal
cd /d "%~dp0"
if not exist node_modules\electron\dist\electron.exe (
  echo First launch: installing the desktop app dependencies...
  where npm >nul 2>nul
  if errorlevel 1 (
    echo Node.js with npm is required. Install the LTS version from https://nodejs.org/ and run this file again.
    pause
    exit /b 1
  )
  call npm install
  if errorlevel 1 (
    echo Installation failed. Check your internet connection and try again.
    pause
    exit /b 1
  )
)
call npm start
