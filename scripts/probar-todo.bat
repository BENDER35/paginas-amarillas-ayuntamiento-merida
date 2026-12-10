@echo off
REM Prueba la version .NET en Windows: compila y hace varias busquedas.
setlocal
cd /d "%~dp0.."
echo == Compilando .NET ==
dotnet build windows-dotnet\PaginasAmarillasMerida\PaginasAmarillasMerida.csproj -c Release
if %ERRORLEVEL% neq 0 ( echo FALLO al compilar & exit /b 1 )
set DLL=windows-dotnet\PaginasAmarillasMerida\bin\Release\net8.0\PaginasAmarillasMerida.dll
echo == Busqueda: policia ==
dotnet %DLL% policia
echo == Persona: osuna ==
dotnet %DLL% --tipo persona osuna
if %ERRORLEVEL% neq 0 ( echo FALLO osuna & exit /b 1 )
echo == Listar todo ==
dotnet %DLL% --listar | findstr "Resultados: 100"
if %ERRORLEVEL% neq 0 ( echo FALLO listar ^(se esperaban 100^) & exit /b 1 )
echo.
echo OK: todas las pruebas .NET han pasado.
exit /b 0
