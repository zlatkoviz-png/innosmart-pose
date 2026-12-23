@echo off
cd /d "%~dp0"
set "EXE=calibrate.exe"
if not exist "%EXE%" set "EXE=dist\calibrate.exe"
if not exist "%EXE%" (
  echo calibrate.exe not found.
  pause
  exit /b 1
)
"%EXE%" --out "%~dp0calib.npz" %*
pause
