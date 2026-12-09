@echo off
rem Compila o trabalho localmente com MiKTeX: pdflatex -> bibtex -> pdflatex x2
cd /d "%~dp0"
call .vscode\tex.cmd pdflatex -interaction=nonstopmode -file-line-error CorpoTexto.tex >nul
call .vscode\tex.cmd bibtex CorpoTexto
call .vscode\tex.cmd pdflatex -interaction=nonstopmode -file-line-error CorpoTexto.tex >nul
call .vscode\tex.cmd pdflatex -interaction=nonstopmode -file-line-error CorpoTexto.tex >nul
findstr /b /c:"!" CorpoTexto.log && (echo. & echo ERROS acima. Veja CorpoTexto.log) || echo OK: CorpoTexto.pdf gerado.
findstr /c:"undefined" CorpoTexto.log
