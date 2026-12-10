@echo off
REM Publica PaginasAmarillasMerida.exe para Windows 64 bits (necesita el SDK de .NET 8 o superior).
setlocal
cd /d "%~dp0"
dotnet publish PaginasAmarillasMerida\PaginasAmarillasMerida.csproj -c Release -r win-x64 --self-contained false -o publish\win-x64
if %ERRORLEVEL% neq 0 (
  echo.
  echo ERROR al publicar. Instala el SDK de .NET desde https://dotnet.microsoft.com/download
  exit /b 1
)
echo.
echo OK: windows-dotnet\publish\win-x64\PaginasAmarillasMerida.exe
exit /b 0
