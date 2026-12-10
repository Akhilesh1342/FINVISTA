@echo off
cd /d "%~dp0"
if not exist ".venv" py -3 -m venv .venv
call .venv\Scripts\activate
python -m pip install --no-index --find-links wheelhouse -r requirements.txt
if errorlevel 1 (
 echo Offline dependencies missing. See README.md
 pause
 exit /b 1
)
set FINVISTA_SECRET=REPLACE_WITH_A_LONG_RANDOM_SECRET
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000
pause
