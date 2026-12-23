@echo off
cd /d "%~dp0"
set "EXE=innoSMART_POSE.exe"
if not exist "%EXE%" set "EXE=dist\innoSMART_POSE.exe"
if not exist "%EXE%" (
  echo innoSMART_POSE.exe not found.
  pause
  exit /b 1
)
if exist calib.npz (
  "%EXE%" --calib calib.npz %*
) else (
  echo calib.npz not found - starting without calibration.
  "%EXE%" %*
)
if errorlevel 1 pause
