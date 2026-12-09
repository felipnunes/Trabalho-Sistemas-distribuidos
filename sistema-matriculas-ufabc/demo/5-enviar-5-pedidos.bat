@echo off
start "Aluno-1" /D "%~dp0" cmd /c pedido.bat 1 "CALC101,SD101"
start "Aluno-2" /D "%~dp0" cmd /c pedido.bat 2 "PROG101"
start "Aluno-3" /D "%~dp0" cmd /c pedido.bat 3 "CALC101,PROG101"
start "Aluno-4" /D "%~dp0" cmd /c pedido.bat 4 "SD101,PROG101"
start "Aluno-5" /D "%~dp0" cmd /c pedido.bat 5 "CALC101"
