#!/bin/sh
# Ejecuta la versión Java. Si falta el JAR lo compila automáticamente.
set -eu
DIR=$(cd "$(dirname "$0")" && pwd)
if [ ! -f "$DIR/paginas-amarillas.jar" ]; then
  "$DIR/build.sh"
fi
cd "$DIR"
exec java -jar "$DIR/paginas-amarillas.jar" "$@"
