@echo off
rem Phone Simulator: start the Flask app and open it in the browser.
rem Close this window (or press Ctrl+C) to stop the simulator.
cd /d "%~dp0"
title Phone Simulator

python -c "import flask" 2>nul
if errorlevel 1 (
  echo Installing Flask...
  python -m pip install -r requirements.txt
  if errorlevel 1 (
    echo Could not install Flask. Is Python installed and on the PATH?
    pause
    exit /b 1
  )
)

rem open the page a moment after the server starts
start "" cmd /c "timeout /t 2 /nobreak >nul & start http://127.0.0.1:5050"
python app.py
pause
