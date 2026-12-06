@echo off
title Sentra AI
cd /d "%~dp0"
echo Iniciando Sentra AI (ventana)...
start "Sentra AI" cmd /k python sentra_ai_gui.py
timeout /t 7 /nobreak >nul
set /p K=<"%~dp0token_movil.txt"
curl.exe -sS "http://127.0.0.1:8777/api/escuchar?k=%K%" >nul
exit
