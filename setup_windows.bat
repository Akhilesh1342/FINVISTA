@echo off
setlocal
cd /d "%~dp0"

echo =====================================
echo       FINVISTA OFFLINE SETUP
echo =====================================

set "VENV=%LOCALAPPDATA%\FINVISTA\venv"

if not exist wheelhouse (
    echo ERROR: Wheelhouse folder not found.
    pause
    exit /b 1
)

if not exist "%VENV%\Scripts\python.exe" (
    echo Creating Python environment...
    py -3.10 -m venv "%VENV%"
    if errorlevel 1 (
        echo ERROR: Python 3.10 is required.
        pause
        exit /b 1
    )
)

echo Installing offline dependencies...
"%VENV%\Scripts\python.exe" -m pip install --no-index --find-links "%~dp0wheelhouse" -r requirements.txt

if errorlevel 1 (
    echo ERROR: Dependency installation failed.
    pause
    exit /b 1
)

echo.
echo FINVISTA setup completed successfully!
pause