# Guía didáctica — Páginas Amarillas del Ayuntamiento de Mérida

> Aprende paso a paso a usar, probar y ampliar el programa. Está pensada para
> **principiantes**: cada apartado se puede seguir en orden y todos los comandos
> funcionan tal cual están escritos.
>
> 🌐 Repositorios: [GitHub](https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida)
> · [GitLab (espejo)](https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida)

## 1. ¿Qué es este programa?

Es una «páginas amarillas» en miniatura del **Ayuntamiento de Mérida** (Extremadura).
En lugar de navegar por la web buscando teléfonos, escribes una palabra —`policia`,
`turismo`, `osuna`— y al instante ves el teléfono, el email, la dirección y el cargo
de quien buscas.

Contiene **100 contactos reales** sacados de la web oficial
(<https://merida.es>, consultado el 10/12/2026):

| Tipo | Qué es | Ejemplos |
|---|---|---|
| `servicio` | Delegaciones y oficinas municipales | Registro General, Urbanismo, Turismo, Policía Local |
| `persona` | Personas de referencia (cargo público) | Alcalde, concejalas y concejales delegados, portavoces |
| `grupo` | Grupos municipales | Grupo PSOE, PP, Vox, X Mérida, Unidas por Mérida |
| `telefono` | Teléfonos de interés | Bomberos, centros de salud, autobuses, 112… |

Hay **dos versiones idénticas en funciones**, para que elijas según tu sistema:

- 🐧 **Linux → Java** (carpeta `java/`): un archivo JAR que no necesita nada más que Java.
- 🪟 **Windows → .NET** (carpeta `windows-dotnet/`): ejecutable `.exe` (necesita
  [.NET 8 o superior](https://dotnet.microsoft.com/download) instalado; el ZIP de la
  release ya trae el `.exe` compilado).

## 2. Requisitos

| Versión | Necesitas | Cómo comprobarlo |
|---|---|---|
| Java (Linux) | Java 17 o superior | `java -version` |
| .NET (Windows) | .NET 8 o superior (SDK para compilar, solo runtime para usar el `.exe`) | `dotnet --version` |

En la mayoría de ordenadores actuales ya viene instalado. Si no lo tienes, descárgalo
desde los enlaces de arriba (en Linux también suele bastar el paquete del sistema,
p. ej. `sudo apt install default-jre` en Debian/Ubuntu).

## 3. Primeros pasos (5 minutos)

Descomprime el ZIP de la release (o clona el repositorio) y entra en la carpeta.

**Linux (Java):**

```sh
./java/ejecutar.sh policia
```

La primera vez compila el programa automáticamente y luego busca. Verás algo así:

```
Páginas Amarillas del Ayuntamiento de Mérida
Búsqueda: policia
Resultados: 3

1. [servicio] Policía Local
   Cargo: Policía local y seguridad vial
   Teléfono: 924380138
   Email: policialocal@merida.es
   ...
```

**Windows (.NET):** abre PowerShell o CMD en la carpeta `windows-dotnet` y ejecuta:

```bat
.\ejecutar.bat policia
```

o directamente el ejecutable ya compilado:

```bat
publish\win-x64\PaginasAmarillasMerida.exe policia
```

## 4. Cómo buscar: las opciones una a una

La idea más importante: **no importa que escribas con o sin acentos, ni en
mayúsculas o minúsculas**. `policia`, `POLICÍA` y `Policia` encuentran lo mismo.

| Quiero… | Comando (Java) | Comando (.NET Windows) |
|---|---|---|
| Buscar una palabra | `./java/ejecutar.sh policia` | `.\ejecutar.bat policia` |
| Buscar varias palabras (todas deben aparecer) | `./java/ejecutar.sh centro salud` | `.\ejecutar.bat centro salud` |
| Solo personas | `./java/ejecutar.sh --tipo persona osuna` | `.\ejecutar.bat --tipo persona osuna` |
| Solo servicios municipales | `./java/ejecutar.sh --tipo servicio turismo` | `.\ejecutar.bat --tipo servicio turismo` |
| Filtrar por categoría | `./java/ejecutar.sh --categoria seguridad --telefono` | `.\ejecutar.bat --categoria seguridad --telefono` |
| Verlo todo | `./java/ejecutar.sh --listar` | `.\ejecutar.bat --listar` |
| Salida para otros programas (JSON) | `./java/ejecutar.sh --json bomberos` | `.\ejecutar.bat --json bomberos` |
| Salida en tabla CSV | `./java/ejecutar.sh --csv --tipo grupo` | `.\ejecutar.bat --csv --tipo grupo` |
| Ayuda / versión | `./java/ejecutar.sh --ayuda` · `--version` | `.\ejecutar.bat --ayuda` · `--version` |

- `--tipo`: `persona`, `servicio`, `grupo` o `telefono`.
- `--telefono` (también `--solo-telefono`): descarta contactos sin teléfono
  (algunas personas de referencia solo tienen email público).
- `--datos <ruta>`: usa otro archivo de datos (ver §7).
- También puedes usar formas cortas: `--buscar policia` y `-b policia` valen igual.
- **Código de salida:** `0` si encuentra algo, `1` si no encuentra nada. Así puedes
  usarlo dentro de otros scripts: `programa buscado || echo "no está"`.

### Modo interactivo

Si ejecutas el programa **sin argumentos**, entra en modo interactivo: escribe una
palabra, pulsa Intro y ve el resultado; escribe `salir` para terminar.

```
./java/ejecutar.sh
> turismo
...
> salir
```

## 5. Ejemplos guiados

**«¿Quién es el alcalde y cómo le escribo?»**

```sh
./java/ejecutar.sh --tipo persona osuna
# 1. [persona] Antonio Rodríguez Osuna — Alcalde de Mérida — alcaldia@merida.es
```

**«Necesito el teléfono de los bomberos»**

```sh
./java/ejecutar.sh 112        # Emergencias
./java/ejecutar.sh bomberos   # 924372861 (directo) · 080 (emergencias)
```

**«Quiero saber quién lleva Educación»**

```sh
./java/ejecutar.sh --tipo persona educacion
# Susana Fajardo Bautista — Concejala delegada de Educación…
```

**«Dame todos los teléfonos de Seguridad»**

```sh
./java/ejecutar.sh --categoria seguridad --telefono
```

**«Pásame los grupos municipales a una hoja de cálculo»**

```sh
./java/ejecutar.sh --csv --tipo grupo > grupos.csv
```

## 6. Comprobar que todo funciona (pruebas)

El proyecto incluye una batería de pruebas automática:

```sh
./scripts/probar-todo.sh        # Linux / macOS
scripts\probar-todo.bat         # Windows (solo .NET)
```

Comprueba que ambas versiones compilan y que las búsquedas clave devuelven lo
esperado (22 comprobaciones). Si algún día cambias los datos o el código, ejecútala
antes de dar nada por bueno. En GitHub y GitLab también se ejecuta sola en cada push
(archivos `probar.yml` y `.gitlab-ci.yml`).

## 7. Añadir o corregir contactos

Todo vive en un único archivo de texto: **`datos/contactos.csv`**
(separador `;`, como usa Excel en español). Cada línea es un contacto con 10 columnas:

```
id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas
```

Ejemplo de una línea nueva:

```
101;servicio;Punto de Información Juvenil;Información para jóvenes;924000000;juventud@merida.es;Calle Ejemplo, 1. Mérida;https://merida.es;Educación;Oficina abierta en horario de mañana
```

1. Añade la línea con un `id` nuevo.
2. Si el texto contiene `;`, envuélvelo entre comillas: `"...;..."`.
3. Ejecuta `./scripts/probar-todo.sh` — si has añadido una fila, actualiza el
   número esperado (`100`) en el script y en esta guía.

Los programas buscan `contactos.csv` en este orden: opción `--datos`, variable de
entorno `PAGINAS_AMARILLAS_DATOS`, carpeta `datos/` junto a donde estés o junto al
programa… y, si no lo encuentran, usan la **copia incrustada** que viaja dentro del
JAR y del `.exe`. Por eso el ejecutable funciona aunque lo copies solo a otra carpeta.

## 8. Compilar desde el código fuente

**Java (Linux):**

```sh
cd java && ./build.sh    # genera paginas-amarillas.jar
```

**Windows (.NET) — necesitas el SDK de .NET:**

```bat
cd windows-dotnet
publicar.bat             REM genera publish\win-x64\PaginasAmarillasMerida.exe
```

> Desde Linux/macOS también puedes publicar el `.exe` de Windows:
> `dotnet publish windows-dotnet/PaginasAmarillasMerida -c Release -r win-x64 --self-contained false -o windows-dotnet/publish/win-x64`
> (así se genera el ZIP de la release, con `scripts/crear-release-zip.sh`).

El código está organizado igual en ambas versiones para poder compararlas
pieza a pieza: `Contacto` (el modelo de datos), `Normalizador` (quita acentos y
mayúsculas), `LectorCsv` (lee el `;`), `Buscador` (filtra) y el `App`/`Program`
principal (argumentos, impresión y modo interactivo). Sin dependencias externas:
solo la biblioteca estándar de Java / .NET.

## 9. Espejo GitHub ⇄ GitLab y la release ZIP

El proyecto vive a la vez en GitHub y en GitLab con un **espejo automático
bidireccional**: lo que empujes (`git push`) en uno aparece en el otro.

- GitHub → GitLab: el workflow `.github/workflows/espejo-gitlab.yml`.
- GitLab → GitHub: el job `mirror-github` de `.gitlab-ci.yml`.
- Respaldo en tu máquina: `scripts/mirror-sync.sh` (con cron cada 10 minutos
  sincroniza sin que tengas que acordarte). `--status` solo comprueba el estado.
  En la máquina del autor está instalado en el crontab cada 10 min.
- ⚠️ Si el pipeline de GitLab se queda en `ci_quota_exceeded`, es que el espacio de
  nombres agotó los minutos gratuitos de GitLab.com ese mes: el YAML y el token están
  bien (verificado), y el cron local mantiene el espejo igualmente.

La **release** (ZIP con el JAR de Java y el `.exe` de Windows ya compilados) se
publica en las páginas de «Releases» de ambos repositorios. Para generarla tú:

```sh
./scripts/crear-release-zip.sh 1.0.0   # deja el ZIP en dist/
```

## 10. Ejercicios para practicar (didácticos)

1. Busca tu concejalía favorita sin acentos (`urbanismo`) y luego con acentos
   (`URBANISMO`). ¿Da el mismo resultado?
2. Lista solo las **personas** y cuenta cuántas hay. Después lista los **grupos**.
3. Busca `centro salud`: ¿por qué aparecen varios centros? Pista: todas las palabras
   deben aparecer en el contacto.
4. Obtén la salida `--json` de `bomberos` y ábrela con un editor: ¿qué campos tiene?
5. Añade un contacto inventado al CSV (§7), ejecútalo con `--datos` apuntando a una
   copia temporal y comprueba que lo encuentra. ¡No olvides revertir el cambio!
6. *(Avanzado)* Lee `Buscador.java` y `Buscador.cs` lado a lado: son el mismo
   algoritmo en dos lenguajes. ¿Qué cambiarías para buscar también por coincidencias
   parciales de palabra (p. ej. `popu` → «Popular»)?

## 11. Preguntas frecuentes

- **«No encuentra nada»** → prueba con una palabra más corta o sin la segunda
  palabra (todas deben coincidir). `centro` a secas encuentra mucho; `centro salud`,
  solo centros de salud.
- **«Sale un error de Java/.NET no encontrado»** → instala el runtime (§2).
- **«¿Los datos están al día?»** → son una foto de merida.es del 10/12/2026.
  Para un teléfono crítico, confírmalo en la web oficial; los teléfonos de
  emergencia son el 112 (y en Mérida: Policía Local 092, Bomberos 080).
- **«¿Puedo usarlo sin internet?»** → sí: los datos van dentro del programa.
- **«¿Es oficial?»** → no; es una herramienta independiente de ayuda, con datos
  públicos del Ayuntamiento.

---
*Guía en otros idiomas: [English](DIDACTIC-GUIDE-EN.md) · [Euskara](GIDA-DIDAKTIKOA-EU.md) · [Asturianu](GUIA-DIDACTICA-AST.md)*
