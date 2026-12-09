@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Iniciando workers
for %%W in (worker-1 worker-2 worker-3) do (
  echo Iniciando %%W...
  start "%%W" cmd /k java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.WorkerMatricula %%W
)
