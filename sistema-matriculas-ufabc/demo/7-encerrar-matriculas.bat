@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Administrador - encerrar
echo ===== ADMINISTRADOR: ENCERRAR MATRICULAS =====
echo.
java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.EstadoMatriculas encerrar
echo.
pause
