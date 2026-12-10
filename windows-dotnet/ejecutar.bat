@echo off
REM Ejecuta la version .NET (Windows). Si ya existe el .exe publicado lo usa; si no, usa dotnet run.
setlocal
cd /d "%~dp0"
if exist "publish\win-x64\PaginasAmarillasMerida.exe" (
  "publish\win-x64\PaginasAmarillasMerida.exe" %*
) else (
  dotnet run --project PaginasAmarillasMerida\PaginasAmarillasMerida.csproj -- %*
)
exit /b %ERRORLEVEL%
