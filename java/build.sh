#!/bin/sh
# Compila la versión Java (Linux) y genera paginas-amarillas.jar ejecutable (sin dependencias).
set -eu
cd "$(dirname "$0")"
rm -rf build/clases
mkdir -p build/clases
find src -name '*.java' > build/fuentes.txt
javac -encoding UTF-8 -d build/clases @build/fuentes.txt
cp ../datos/contactos.csv build/clases/contactos.csv
jar --create --file paginas-amarillas.jar --main-class es.merida.paginasamarillas.App -C build/clases .
chmod +x ejecutar.sh
echo "OK: java/paginas-amarillas.jar"
