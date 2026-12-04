@echo off
setlocal
cd /d "%~dp0"
title LF_SHORTPROMPTS - Lokaler Server
py -3 -c "import sys; sys.exit(sys.version_info < (3,9))" >nul 2>&1
if not errorlevel 1 (
    py -3 -B server.py --open-browser
    goto finished
)
python -c "import sys; sys.exit(sys.version_info < (3,9))" >nul 2>&1
if not errorlevel 1 (
    python -B server.py --open-browser
    goto finished
)
echo Python 3.9 oder neuer fehlt. Bitte Python installieren und erneut starten.
pause
exit /b 1
:finished
if errorlevel 1 pause
endlocal
