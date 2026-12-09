@echo off
call "%~dp0config.bat" || exit /b
cd /d "%APP%"
title Preparacao
echo ===== PREPARANDO A DEMONSTRACAO =====
echo ZooKeeper: %ZK%
echo.
echo [1/4] Compilando o projeto (javac)...
if exist build rmdir /s /q build
mkdir build
javac -nowarn -encoding UTF-8 -d build -cp "%ZK%\lib\*" src\main\java\br\edu\ufabc\*.java
if errorlevel 1 (
  echo ERRO na compilacao. Verifique se o JDK 17+ esta instalado.
  pause
  exit /b 1
)
copy /y src\main\resources\*.txt build\ >nul
echo [2/4] Cadastrando os alunos no ZooKeeper...
java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.CadastroAlunos
echo [3/4] Voltando o periodo para AGUARDANDO...
call "%ZK%\bin\zkCli.cmd" -server 127.0.0.1:2181 set /matriculas/controle/status AGUARDANDO >nul 2>&1
echo [4/4] Limpando a simulacao anterior...
java %JAVA_OPTS% -cp "%CP%" br.edu.ufabc.EstadoMatriculas reiniciar
echo.
echo Pronto.
pause
