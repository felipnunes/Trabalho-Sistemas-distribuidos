@echo off
call "%~dp0config.bat" || exit /b
title ZooKeeper (servidor)
if not exist "%ZK%\conf\zoo.cfg" (
  echo Criando "%ZK%\conf\zoo.cfg"...
  (echo tickTime=2000& echo dataDir=C:/temp/zookeeper-data& echo clientPort=2181& echo admin.enableServer=false) > "%ZK%\conf\zoo.cfg"
)
echo ===== Servidor ZooKeeper: %ZK% =====
call "%ZK%\bin\zkServer.cmd"
pause
