#!/bin/sh
# Prueba completa: compila Java y .NET y verifica las búsquedas en ambas versiones.
# Uso:  ./scripts/probar-todo.sh
set -u
cd "$(dirname "$0")/.."
PASS=0; FAIL=0; SALIDA_TMP=$(mktemp)

ok()   { PASS=$((PASS+1)); printf '  OK   %s\n' "$1"; }
fallo(){ FAIL=$((FAIL+1)); printf '  FALLO %s\n' "$1"; }

comprueba() { # nombre, salida_esperada_regex, salida_real
  if printf '%s' "$3" | grep -q "$2"; then ok "$1"; else fallo "$1 (no contiene: $2)"; fi
}

echo "== Compilando Java (Linux) =="
if ./java/build.sh >"$SALIDA_TMP" 2>&1; then ok "javac + JAR"; else fallo "compilar Java"; cat "$SALIDA_TMP"; fi
JAVA="./java/ejecutar.sh"

echo "== Compilando .NET (Windows) =="
DOTNET_DLL=""
if command -v dotnet >/dev/null 2>&1; then
  if dotnet build windows-dotnet/PaginasAmarillasMerida/PaginasAmarillasMerida.csproj -c Release >"$SALIDA_TMP" 2>&1; then
    ok "dotnet build"
    DOTNET_DLL="windows-dotnet/PaginasAmarillasMerida/bin/Release/net8.0/PaginasAmarillasMerida.dll"
  else
    fallo "dotnet build"; cat "$SALIDA_TMP"
  fi
else
  echo "  (sin dotnet en esta máquina: se omiten las pruebas .NET)"
fi
run_dotnet() { dotnet "$DOTNET_DLL" "$@"; }

echo "== Pruebas Java =="
S=$($JAVA policia);                 comprueba "java: busca 'policia' sin acento" 'Policía Local' "$S"
S=$($JAVA educacion);              comprueba "java: busca 'educacion' sin acento" 'Educación' "$S"
S=$($JAVA --tipo persona osuna);   comprueba "java: persona Osuna (alcalde)" 'Antonio Rodríguez Osuna' "$S"
S=$($JAVA --tipo persona osuna);   comprueba "java: email del alcalde" 'alcaldia@merida.es' "$S"
S=$($JAVA --categoria seguridad --telefono); comprueba "java: categoría Seguridad con teléfono" 'Bomberos' "$S"
S=$($JAVA --json bomberos);        comprueba "java: JSON bomberos" '"telefono":"924372861"' "$S"
if command -v python3 >/dev/null 2>&1 && printf '%s' "$S" | python3 -c 'import json,sys; d=json.load(sys.stdin); assert d[0]["nombre"]=="Bomberos"' 2>/dev/null; then ok "java: JSON válido"; elif command -v python3 >/dev/null 2>&1; then fallo "java: JSON válido"; else echo "  (sin python3: se omite validar el JSON)"; fi
S=$($JAVA --listar);               comprueba "java: listar todo = 100" 'Resultados: 100' "$S"
$JAVA zzzzzzz >/dev/null 2>&1;     if [ $? -eq 1 ]; then ok "java: sin resultados sale con código 1"; else fallo "java: sin resultados sale con código 1"; fi
S=$(printf 'turismo\nsalir\n' | $JAVA); comprueba "java: modo interactivo" '924380162' "$S"
$JAVA --csv --tipo grupo >/dev/null 2>&1; if [ $? -eq 0 ]; then ok "java: --csv --tipo grupo"; else fallo "java: --csv --tipo grupo"; fi

if [ -n "$DOTNET_DLL" ]; then
  echo "== Pruebas .NET =="
  S=$(run_dotnet policia);               comprueba "dotnet: busca 'policia' sin acento" 'Policía Local' "$S"
  S=$(run_dotnet --tipo persona osuna);  comprueba "dotnet: persona Osuna (alcalde)" 'Antonio Rodríguez Osuna' "$S"
  S=$(run_dotnet educacion);             comprueba "dotnet: busca 'educacion' sin acento" 'Educación' "$S"
  S=$(run_dotnet --listar);              comprueba "dotnet: listar todo = 100" 'Resultados: 100' "$S"
  S=$(run_dotnet --json bomberos)
  if command -v python3 >/dev/null 2>&1 && printf '%s' "$S" | python3 -c 'import json,sys; d=json.load(sys.stdin); assert d[0]["nombre"]=="Bomberos"' 2>/dev/null; then ok "dotnet: JSON válido"; elif command -v python3 >/dev/null 2>&1; then fallo "dotnet: JSON válido"; else echo "  (sin python3: se omite validar el JSON)"; fi
  run_dotnet zzzzzzz >/dev/null 2>&1;    if [ $? -eq 1 ]; then ok "dotnet: sin resultados sale con código 1"; else fallo "dotnet: sin resultados sale con código 1"; fi
  S=$(printf 'turismo\nsalir\n' | run_dotnet); comprueba "dotnet: modo interactivo" '924380162' "$S"
fi

echo "== Paridad Java/.NET =="
NJ=$($JAVA --listar | grep -o 'Resultados: [0-9]*' | head -1)
if [ -n "$DOTNET_DLL" ]; then
  ND=$(run_dotnet --listar | grep -o 'Resultados: [0-9]*' | head -1)
  if [ "$NJ" = "$ND" ]; then ok "mismo número de contactos ($NJ)"; else fallo "paridad de conteo: Java=$NJ .NET=$ND"; fi
fi

# Validez del CSV de datos
if command -v python3 >/dev/null 2>&1; then
python3 - <<'PY'
import csv,sys
rows=list(csv.DictReader(open('datos/contactos.csv',encoding='utf-8'),delimiter=';'))
assert len(rows)==100, len(rows)
assert all(r['nombre'] and r['tipo'] in ('persona','servicio','grupo','telefono') for r in rows)
print('CSV_OK')
PY
if [ $? -eq 0 ]; then ok "datos/contactos.csv: 100 filas válidas"; else fallo "datos/contactos.csv válido"; fi
else
  echo "  (sin python3: se omite validar el CSV)"
fi

rm -f "$SALIDA_TMP"
echo "== Resultado: $PASS OK, $FAIL fallos =="
[ "$FAIL" -eq 0 ]
