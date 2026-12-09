@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Estado no ZooKeeper
echo ===== NOS DE COORDENACAO NO ZOOKEEPER =====
for %%P in (/matriculas/fila /matriculas/processando /matriculas/eleicao /matriculas/locks/CALC101 /matriculas/locks/PROG101 /matriculas/locks/SD101) do (
  echo.
  echo ls %%P
  call "%ZK%\bin\zkCli.cmd" -server 127.0.0.1:2181 ls %%P 2>nul | findstr /r "^\["
)
echo.
pause
