
@echo off
echo Preparing FINVISTA offline dependencies...
cd /d "%~dp0"

py -3.10 -m pip download -r requirements.txt -d wheelhouse

echo.
echo Dependency preparation complete.
pause
