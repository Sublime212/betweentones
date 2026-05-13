@echo off
REM Between Tones — local dev server
REM Serves index.html at http://localhost:8000 and opens the default browser.
cd /d "%~dp0"
where py >nul 2>nul
if %ERRORLEVEL%==0 (
  start "BT Local Server" py -m http.server 8000
) else (
  start "BT Local Server" python -m http.server 8000
)
timeout /t 2 /nobreak >nul
start "" http://localhost:8000
