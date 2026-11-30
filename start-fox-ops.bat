@echo off
cd /d "%~dp0"
set PORT=4173
start "" "http://localhost:%PORT%/index.html"
python -m http.server %PORT% --bind 127.0.0.1