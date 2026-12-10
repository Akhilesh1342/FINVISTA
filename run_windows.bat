@echo off
cd /d "%~dp0"
if not exist ".venv" (
  echo Creating virtual environment...
  py -3 -m venv .venv
)
call .venv\Scripts\activate
python -m pip install --no-index --find-links wheelhouse -r requirements.txt
if errorlevel 1 (
  echo.
  echo Offline packages were not found or installation failed.
  echo Follow README.md to prepare the wheelhouse on an approved staging PC.
  pause
  exit /b 1
)
set FINVISTA_SECRET=REPLACE_WITH_A_LONG_RANDOM_SECRET
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
pause
