@echo off
set /p K=<"%~dp0token_movil.txt"
curl.exe -sS "http://127.0.0.1:8777/api/escuchar?k=%K%"
echo.
pause
