@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Administrador - abrir
echo ===== ADMINISTRADOR: ABRIR MATRICULAS =====
echo.
java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.EstadoMatriculas iniciar
echo.
pause
