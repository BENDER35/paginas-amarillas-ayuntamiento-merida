#!/bin/sh
# Crea el ZIP de la release con las versiones Java (Linux) y .NET (Windows ya publicada).
# Uso: ./scripts/crear-release-zip.sh [version]   (defecto: 1.0.0)
# Genera:  dist/paginas-amarillas-ayuntamiento-merida-v<VERSION>.zip
set -eu
VERSION=${1:-1.0.0}
RAIZ=$(cd "$(dirname "$0")/.." && pwd)
cd "$RAIZ"
NOMBRE="paginas-amarillas-ayuntamiento-merida-v$VERSION"
STAGE=$(mktemp -d)
DESTINO="$STAGE/$NOMBRE"
mkdir -p "$DESTINO" dist

echo "Compilando Java e incorporando el JAR..."
./java/build.sh >/dev/null

echo "Publicando .NET para Windows (win-x64)..."
rm -rf windows-dotnet/publish/win-x64
dotnet publish windows-dotnet/PaginasAmarillasMerida/PaginasAmarillasMerida.csproj \
  -c Release -r win-x64 --self-contained false -o windows-dotnet/publish/win-x64 >/dev/null

echo "Montando la estructura del ZIP..."
cp README.md LICENSE "$DESTINO/"
cp -R datos docs scripts "$DESTINO/"
mkdir -p "$DESTINO/java" "$DESTINO/windows-dotnet"
cp java/build.sh java/ejecutar.sh java/paginas-amarillas.jar "$DESTINO/java/"
cp -R java/src "$DESTINO/java/src"
cp windows-dotnet/ejecutar.bat windows-dotnet/publicar.bat "$DESTINO/windows-dotnet/"
cp -R windows-dotnet/PaginasAmarillasMerida "$DESTINO/windows-dotnet/PaginasAmarillasMerida"
cp -R windows-dotnet/publish "$DESTINO/windows-dotnet/publish"
# Limpiar artefactos de desarrollo que no deben ir en la release
rm -rf "$DESTINO/windows-dotnet/PaginasAmarillasMerida/bin" \
       "$DESTINO/windows-dotnet/PaginasAmarillasMerida/obj" \
       "$DESTINO/scripts/__pycache__"
find "$DESTINO" -name '.DS_Store' -delete

ZIP="dist/$NOMBRE.zip"
rm -f "$ZIP"
(cd "$STAGE" && zip -qr "$RAIZ/$ZIP" "$NOMBRE")
rm -rf "$STAGE"
echo "OK: $ZIP ($(du -h "$ZIP" | cut -f1))"
unzip -l "$ZIP" | head -30
