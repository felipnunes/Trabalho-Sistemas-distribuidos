@echo off
rem Roda uma ferramenta do LaTeX (pdflatex, bibtex...) achando o MiKTeX sozinho.
rem Uso: tex.cmd pdflatex [argumentos...]
rem Procura em F:\MiKTeX, nas pastas padrao de instalacao do MiKTeX e, por fim, no PATH.
setlocal
set "PROG=%~1"
set "EXE="
for %%D in ("F:\MiKTeX\miktex\bin\x64" "%LOCALAPPDATA%\Programs\MiKTeX\miktex\bin\x64" "%ProgramFiles%\MiKTeX\miktex\bin\x64") do (
  if not defined EXE if exist "%%~D\%PROG%.exe" set "EXE=%%~D\%PROG%.exe"
)
if not defined EXE (
  where "%PROG%" >nul 2>nul && set "EXE=%PROG%"
)
if not defined EXE (
  echo [tex.cmd] Nao encontrei "%PROG%". Instale o MiKTeX: https://miktex.org/download 1>&2
  exit /b 1
)
shift
"%EXE%" %1 %2 %3 %4 %5 %6 %7 %8 %9
