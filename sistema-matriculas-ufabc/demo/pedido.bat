@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Aluno %~1
echo ===== ALUNO %~1: pedido de %~2 =====
java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.FilaMatriculas p "%~1;%~2"
timeout /t 5 >nul
exit
