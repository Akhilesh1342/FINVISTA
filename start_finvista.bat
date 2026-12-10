@echo off
cd /d "%~dp0"

set "VENV=%LOCALAPPDATA%\FINVISTA\venv"

if not exist "%VENV%\Scripts\python.exe" (
    echo Please run setup_windows.bat first.
    pause
    exit /b 1
)

set FINVISTA_SECRET=local-testing-secret-change-this
echo Starting FINVISTA...

"%VENV%\Scripts\python.exe" -m uvicorn app.main:app --host 127.0.0.1 --port 8000

pause