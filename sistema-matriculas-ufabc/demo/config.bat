@echo off
rem ============================================================
rem  Configuracao comum dos scripts da demonstracao.
rem  ZK = pasta do ZooKeeper. Padrao da apresentacao:
rem       C:\temp\apache-zookeeper-3.9.7-bin
rem  Se nao existir, usa o zkServer.cmd que estiver no PATH.
rem ============================================================
if not defined ZK set "ZK=C:\temp\apache-zookeeper-3.9.7-bin"
if not exist "%ZK%\bin\zkServer.cmd" for %%i in (zkServer.cmd) do if not "%%~$PATH:i"=="" set "ZK=%%~dp$PATH:i.."
if not exist "%ZK%\bin\zkServer.cmd" (
  echo ERRO: ZooKeeper nao encontrado em "%ZK%".
  echo Ajuste a variavel ZK no arquivo demo\config.bat.
  pause
  exit /b 1
)
for %%i in ("%ZK%") do set "ZK=%%~fi"
if not defined JAVA_HOME for /f "delims=" %%j in ('where javac 2^>nul') do if not defined JAVA_HOME set "JAVA_HOME=%%~dpj.."
if defined JAVA_HOME for %%i in ("%JAVA_HOME%") do set "JAVA_HOME=%%~fi"
for %%i in ("%~dp0..") do set "APP=%%~fi"
set "CP=%APP%\build;%ZK%\lib\*"
set JAVA_OPTS="-Dlogback.configurationFile=%~dp0logback-demo.xml"
exit /b 0
