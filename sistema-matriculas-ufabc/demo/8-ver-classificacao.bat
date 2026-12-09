@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Classificacao
echo ===== CLASSIFICACAO COMPLETA =====
echo.
java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.ControleDisciplinas listar
echo.
pause
