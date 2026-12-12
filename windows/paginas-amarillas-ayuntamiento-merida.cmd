@echo off
rem Lanzador Windows para Páginas Amarillas del Ayuntamiento de Mérida (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0paginas-amarillas-ayuntamiento-merida.ps1" %*
exit /b %ERRORLEVEL%
