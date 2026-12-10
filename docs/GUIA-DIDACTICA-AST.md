# Guía didáctica — Páxines marielles del Conceyu de Mérida

> Aprende pasu a pasu a usar, probar y ampliar el programa. Ta pensada pa
> **principiantes**: cada apartáu puédese siguir n'orde y tolos comandos
> funcionen tal cual tán escritos.
>
> 🌐 Repositorios: [GitHub](https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida)
> · [GitLab (espeyu)](https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida)

## 1. ¿Qué ye esti programa?

Ye unes «páxines marielles» en miniatura del **Conceyu de Mérida** (Estremadura).
En vez de navegar pela web buscando teléfonos, escribes una pallabra —`policia`,
`turismo`, `osuna`— y al intre ves el teléfono, el corréu, la direición y el cargu
de quien busques.

Contién **100 contautos reales** sacaos de la web oficial
(<https://merida.es>, consultáu el 10/12/2026):

| Tipu | Qué ye | Exemplos |
|---|---|---|
| `servicio` | Delegaciones y oficines municipales | Rexistru Xeneral, Urbanismu, Turismu, Policía Llocal |
| `persona` | Persones de referencia (cargu públicu) | Alcalde, conceyales delegaes, portavoces |
| `grupo` | Grupos municipales | Grupu PSOE, PP, Vox, X Mérida, Unides por Mérida |
| `telefono` | Teléfonos d'interés | Bomberos, centros de salú, autobuses, 112… |

Hai **dos versiones idéntiques en funciones**, pa que escueyas según el to sistema:

- 🐧 **Linux → Java** (carpeta `java/`): un archivu JAR que nun precisa nada más que Java.
- 🪟 **Windows → .NET** (carpeta `windows-dotnet/`): executable `.exe` (precisa
  [.NET 8 o superior](https://dotnet.microsoft.com/download) instaláu; el ZIP de la
  release yá traye'l `.exe` compiláu).

## 2. Requisitos

| Versión | Precises | Cómo comprobalo |
|---|---|---|
| Java (Linux) | Java 17 o superior | `java -version` |
| .NET (Windows) | .NET 8 o superior (SDK pa compilar, solo runtime pa usar el `.exe`) | `dotnet --version` |

Na mayoría de los ordenadores actuales yá vien instaláu. Si nun lo tienes,
descárgalu dende los enllaces d'arriba (en Linux tamién suelta bastar el paquete
del sistema, p. ex. `sudo apt install default-jre` en Debian/Ubuntu).

## 3. Primeros pasos (5 minutos)

Descomprime el ZIP de la release (o clona'l repositoriu) y entra na carpeta.

**Linux (Java):**

```sh
./java/ejecutar.sh policia
```

La primer vegada compila'l programa automáticamente y llueu busca. Verás daqué asina:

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

**Windows (.NET):** abre PowerShell o CMD na carpeta `windows-dotnet` y executa:

```bat
.\ejecutar.bat policia
```

o directamente el executable yá compiláu:

```bat
publish\win-x64\PaginasAmarillasMerida.exe policia
```

## 4. Cómo buscar: les opciones una a una

La idea más importante: **nun importa que escribas con o sin acentos, ni en
mayúscules o minúscules**. `policia`, `POLICÍA` y `Policia` atopen lo mesmo.

| Quiero… | Comando (Java) | Comando (.NET Windows) |
|---|---|---|
| Buscar una pallabra | `./java/ejecutar.sh policia` | `.\ejecutar.bat policia` |
| Buscar varies pallabres (toles tienen qu'apaecer) | `./java/ejecutar.sh centro salud` | `.\ejecutar.bat centro salud` |
| Solo persones | `./java/ejecutar.sh --tipo persona osuna` | `.\ejecutar.bat --tipo persona osuna` |
| Solo servicios municipales | `./java/ejecutar.sh --tipo servicio turismo` | `.\ejecutar.bat --tipo servicio turismo` |
| Filtrar por categoría | `./java/ejecutar.sh --categoria seguridad --telefono` | `.\ejecutar.bat --categoria seguridad --telefono` |
| Velo too | `./java/ejecutar.sh --listar` | `.\ejecutar.bat --listar` |
| Salida pa otros programes (JSON) | `./java/ejecutar.sh --json bomberos` | `.\ejecutar.bat --json bomberos` |
| Salida en tabla CSV | `./java/ejecutar.sh --csv --tipo grupo` | `.\ejecutar.bat --csv --tipo grupo` |
| Ayuda / versión | `./java/ejecutar.sh --ayuda` · `--version` | `.\ejecutar.bat --ayuda` · `--version` |

- `--tipo`: `persona`, `servicio`, `grupo` o `telefono`.
- `--telefono` (tamién `--solo-telefono`): descarta contautos ensin teléfono
  (dalgunes persones de referencia solo tienen corréu públicu).
- `--datos <ruta>`: usa otru archivu de datos (ver §7).
- Tamién puédes usar formes curties: `--buscar policia` y `-b policia` valen igual.
- **Códigu de salida:** `0` si atopa daqué, `1` si nun atopa nada. Asina puédes
  usalo dientro d'otros scripts: `programa buscado || echo "nun ta"`.

### Mou interactivo

Si executes el programa **ensin argumentos**, entra en mou interactivo: escribes
una pallabra, primes Intro y ves el resultáu; escribes `salir` pa terminar.

```
./java/ejecutar.sh
> turismo
...
> salir
```

## 5. Exemplos guíaos

**«¿Quién ye l'alcalde y cómo-y escribo?»**

```sh
./java/ejecutar.sh --tipo persona osuna
# 1. [persona] Antonio Rodríguez Osuna — Alcalde de Mérida — alcaldia@merida.es
```

**«Necesito'l teléfono de los bomberos»**

```sh
./java/ejecutar.sh 112        # Emerxencies
./java/ejecutar.sh bomberos   # 924372861 (directu) · 080 (emerxencies)
```

**«¿Quién lleva Educación?»**

```sh
./java/ejecutar.sh --tipo persona educacion
# Susana Fajardo Bautista — Concejala delegada de Educación…
```

**«Dame tolos teléfonos de Seguridá»**

```sh
./java/ejecutar.sh --categoria seguridad --telefono
```

**«Pásame los grupos municipales a una fueya de cálculu»**

```sh
./java/ejecutar.sh --csv --tipo grupo > grupos.csv
```

## 6. Comprobar que too funciona (pruebes)

El proyeutu inclúi una batería de pruebes automática:

```sh
./scripts/probar-todo.sh        # Linux / macOS
scripts\probar-todo.bat         # Windows (solo .NET)
```

Comprueba que dambes versiones compilen y que les busques clave devuelven lo
esperáu (22 comprobaciones). Si dalgún día camncies los datos o'l códigu,
execútala enantes de dar nada por bonu. En GitHub y GitLab tamién s'executa
sola en cada push (archivos `probar.yml` y `.gitlab-ci.yml`).

## 7. Añadir o correxir contautos

Too vive nun únicu archivu de testu: **`datos/contactos.csv`**
(separador `;`, como usa Excel n'español). Cada llinia ye un contautu con 10 columnes:

```
id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas
```

Exemplu d'una llinia nueva:

```
101;servicio;Punto de Información Juvenil;Información para jóvenes;924000000;juventud@merida.es;Calle Ejemplo, 1. Mérida;https://merida.es;Educación;Oficina abierta en horario de mañana
```

1. Añade la llinia con un `id` nuevu.
2. Si'l testu contién `;`, arrodiálo ente comines: `"...;..."`.
3. Executa `./scripts/probar-todo.sh` — si añedisti una fila, actualiza'l
   númberu esperáu (`100`) nel script y nesta guía.

Los programes busquen `contactos.csv` nesti orde: opción `--datos`, variable
d'entornu `PAGINAS_AMARILLAS_DATOS`, carpeta `datos/` junto a onde tas o junto
al programa… y, si nun lu atopen, usen la **copia inxertada** que viaxa dientro
del JAR y del `.exe`. Por eso l'executable funciona anque lu copies solo a otra carpeta.

## 8. Compilar dende'l códigu fonte

**Java (Linux):**

```sh
cd java && ./build.sh    # xenera paginas-amarillas.jar
```

**Windows (.NET) — precís el SDK de .NET:**

```bat
cd windows-dotnet
publicar.bat             REM xenera publish\win-x64\PaginasAmarillasMerida.exe
```

> Dende Linux/macOS tamién puédes publicar el `.exe` de Windows:
> `dotnet publish windows-dotnet/PaginasAmarillasMerida -c Release -r win-x64 --self-contained false -o windows-dotnet/publish/win-x64`
> (asina se xenera'l ZIP de la release, con `scripts/crear-release-zip.sh`).

El códigu ta organizáu igual en dambes versiones pa poder comparales pieza a
pieza: `Contacto` (el modelu de datos), `Normalizador` (quita acentos y
mayúscules), `LectorCsv` (llé'l `;`), `Buscador` (filtra) y el `App`/`Program`
principal (argumentos, impresión y mou interactivo). Ensin dependencies
esterne: solo la biblioteca estándar de Java / .NET.

## 9. Espeyu GitHub ⇄ GitLab y la release ZIP

El proyeutu vive a la vez en GitHub y GitLab con un **espeyu automáticu
bidireccional**: lo que subas (`git push`) nunu apaez nel otru.

- GitHub → GitLab: el workflow `.github/workflows/espejo-gitlab.yml`.
- GitLab → GitHub: el job `mirror-github` de `.gitlab-ci.yml`.
- Respaldu na to máquina: `scripts/mirror-sync.sh` (con cron cada 10 minutos
  sincroniza ensin que tengas que alcordate). `--status` solo informa del estáu.

La **release** (ZIP col JAR de Java y el `.exe` de Windows yá compilaos) publícase
nes páxines de «Releases» de dambos repositorios. Pa xenerala tu:

```sh
./scripts/crear-release-zip.sh 1.0.0   # dexa'l ZIP en dist/
```

## 10. Exercicios pa practicar (didácticos)

1. Busca la to conceyalía favorita ensin acentos (`urbanismo`) y llueu con
   acentos (`URBANISMO`). ¿Da'l mesmu resultáu?
2. Llista solo les **persones** y cunta cuántes hai. Depués llista los **grupos**.
3. Busca `centro salud`: ¿por qué apaecen dellos centros? Pista: toles pallabres
   tienen qu'apaecer nel contautu.
4. Obtén la salida `--json` de `bomberos` y ábrela con un editor: ¿qué campos tien?
5. Añade un contautu inventáu al CSV (§7), execútalu con `--datos` apuntando a una
   copia temporal y comprueba que lu atopa. ¡Nun escaezas revertir el cambiu!
6. *(Avanzao)* Llee `Buscador.java` y `Buscador.cs` llau a llau: ye'l mesmu
   algoritmu en dos llingües. ¿Qué camudaríes pa buscar tamién por coincidencies
   parciales de pallabra (p. ex. `popu` → «Popular»)?

## 11. Preguntes frecuentes

- **«Nun atopa nada»** → prueba con una pallabra más corta o ensin la segunda
  pallabra (toles tienen que coincidir). `centro` a secas atopa muncho; `centro salud`,
  solo centros de salú.
- **«Sale un error de Java/.NET nun atopáu»** → instala'l runtime (§2).
- **«¿Los datos tán al día?»** → son una semeya de merida.es del 10/12/2026.
  Pa un teléfono críticu, confírmalo na web oficial; los teléfonos d'emerxencia
  son el 112 (y en Mérida: Policía Llocal 092, Bomberos 080).
- **«¿Puedo usalo ensin internet?»** → sí: los datos van dientro del programa.
- **«¿Ye oficial?»** → non; ye una ferramienta independiente d'ayuda, colos datos
  públicos del Conceyu.

---
*Guía n'otros idiomes: [Español](GUIA-DIDACTICA-ES.md) · [English](DIDACTIC-GUIDE-EN.md) · [Euskara](GIDA-DIDAKTIKOA-EU.md)*
