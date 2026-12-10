# Didactic guide — Yellow Pages of the Mérida City Council

> Learn step by step how to use, test and extend the program. Written for
> **beginners**: every section can be followed in order and every command works as written.
>
> 🌐 Repositories: [GitHub](https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida)
> · [GitLab (mirror)](https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida)

## 1. What is this program?

It is a miniature "yellow pages" for the **Mérida City Council** (Extremadura, Spain).
Instead of browsing the website hunting for phone numbers, you type a word —
`policia`, `turismo`, `osuna` — and instantly see the phone, email, address and job
title of who you are looking for.

It contains **100 real contacts** taken from the official website
(<https://merida.es>, checked on 10/12/2026):

| Type | What it is | Examples |
|---|---|---|
| `servicio` | Municipal departments and offices | Registro General, Urbanismo, Turismo, Policía Local |
| `persona` | Reference people (public office) | Mayor, delegated councillors, spokespersons |
| `grupo` | Municipal groups | Grupo PSOE, PP, Vox, X Mérida, Unidas por Mérida |
| `telefono` | Numbers of interest | Fire brigade, health centres, buses, 112… |

There are **two functionally identical versions**; pick according to your system:

- 🐧 **Linux → Java** (`java/` folder): a single JAR that needs nothing but Java.
- 🪟 **Windows → .NET** (`windows-dotnet/` folder): an `.exe` file (needs
  [.NET 8 or newer](https://dotnet.microsoft.com/download); the release ZIP already
  includes the built `.exe`).

## 2. Requirements

| Version | You need | How to check |
|---|---|---|
| Java (Linux) | Java 17 or newer | `java -version` |
| .NET (Windows) | .NET 8 or newer (SDK only for building, just the runtime to use the `.exe`) | `dotnet --version` |

Most current computers already have it. If not, download it from the links above
(on Linux the system package often suffices, e.g. `sudo apt install default-jre`
on Debian/Ubuntu).

## 3. First steps (5 minutes)

Unzip the release ZIP (or clone the repository) and enter the folder.

**Linux (Java):**

```sh
./java/ejecutar.sh policia
```

The first time it compiles the program automatically, then searches. You will see:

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

**Windows (.NET):** open PowerShell or CMD in the `windows-dotnet` folder and run:

```bat
.\ejecutar.bat policia
```

or directly the already-built executable:

```bat
publish\win-x64\PaginasAmarillasMerida.exe policia
```

## 4. How to search: the options one by one

The key idea: **accents and capitalisation do not matter**. `policia`, `POLICÍA`
and `Policia` all find the same thing.

| I want to… | Command (Java) | Command (.NET Windows) |
|---|---|---|
| Search one word | `./java/ejecutar.sh policia` | `.\ejecutar.bat policia` |
| Search several words (all must appear) | `./java/ejecutar.sh centro salud` | `.\ejecutar.bat centro salud` |
| People only | `./java/ejecutar.sh --tipo persona osuna` | `.\ejecutar.bat --tipo persona osuna` |
| Municipal services only | `./java/ejecutar.sh --tipo servicio turismo` | `.\ejecutar.bat --tipo servicio turismo` |
| Filter by category | `./java/ejecutar.sh --categoria seguridad --telefono` | `.\ejecutar.bat --categoria seguridad --telefono` |
| See everything | `./java/ejecutar.sh --listar` | `.\ejecutar.bat --listar` |
| Output for other programs (JSON) | `./java/ejecutar.sh --json bomberos` | `.\ejecutar.bat --json bomberos` |
| CSV table output | `./java/ejecutar.sh --csv --tipo grupo` | `.\ejecutar.bat --csv --tipo grupo` |
| Help / version | `./java/ejecutar.sh --ayuda` · `--version` | `.\ejecutar.bat --ayuda` · `--version` |

- `--tipo`: `persona`, `servicio`, `grupo` or `telefono`.
- `--telefono` (also `--solo-telefono`): drops contacts without a phone number
  (some reference people only publish an email).
- `--datos <path>`: use a different data file (see §7).
- Short forms also work: `--buscar policia` and `-b policia`.
- **Exit code:** `0` if something was found, `1` if not. Handy inside scripts:
  `program searched || echo "not found"`.

### Interactive mode

Run the program **with no arguments** to enter interactive mode: type a word,
press Enter, see the result; type `salir` to quit.

```
./java/ejecutar.sh
> turismo
...
> salir
```

## 5. Guided examples

**"Who is the mayor and how do I write to them?"**

```sh
./java/ejecutar.sh --tipo persona osuna
# 1. [persona] Antonio Rodríguez Osuna — Alcalde de Mérida — alcaldia@merida.es
```

**"I need the fire brigade's number"**

```sh
./java/ejecutar.sh 112        # Emergencias
./java/ejecutar.sh bomberos   # 924372861 (direct) · 080 (emergency)
```

**"Who is in charge of Education?"**

```sh
./java/ejecutar.sh --tipo persona educacion
# Susana Fajardo Bautista — Concejala delegada de Educación…
```

**"Give me every Safety phone number"**

```sh
./java/ejecutar.sh --categoria seguridad --telefono
```

**"Put the municipal groups into a spreadsheet"**

```sh
./java/ejecutar.sh --csv --tipo grupo > grupos.csv
```

## 6. Checking everything works (tests)

The project ships an automatic test battery:

```sh
./scripts/probar-todo.sh        # Linux / macOS
scripts\probar-todo.bat         # Windows (.NET only)
```

It verifies that both versions compile and that the key searches return what they
should (22 checks). Run it whenever you change data or code before trusting the
result. On GitHub and GitLab it also runs automatically on every push
(`probar.yml` and `.gitlab-ci.yml`).

## 7. Adding or fixing contacts

Everything lives in a single text file: **`datos/contactos.csv`**
(`;` separator, as Spanish Excel uses). Each line is one contact with 10 columns:

```
id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas
```

Example of a new line:

```
101;servicio;Punto de Información Juvenil;Información para jóvenes;924000000;juventud@merida.es;Calle Ejemplo, 1. Mérida;https://merida.es;Educación;Oficina abierta en horario de mañana
```

1. Add the line with a new `id`.
2. If the text contains `;`, wrap it in quotes: `"...;..."`.
3. Run `./scripts/probar-todo.sh` — if you added a row, update the expected number
   (`100`) in the script and in this guide.

The programs look for `contactos.csv` in this order: `--datos` option,
`PAGINAS_AMARILLAS_DATOS` environment variable, a `datos/` folder next to where you
are or next to the program… and if none is found, they fall back to the **embedded
copy** shipped inside the JAR and the `.exe`. That is why the executable works even
when copied alone into another folder.

## 8. Building from source

**Java (Linux):**

```sh
cd java && ./build.sh    # produces paginas-amarillas.jar
```

**Windows (.NET) — you need the .NET SDK:**

```bat
cd windows-dotnet
publicar.bat             REM produces publish\win-x64\PaginasAmarillasMerida.exe
```

> From Linux/macOS you can also publish the Windows `.exe`:
> `dotnet publish windows-dotnet/PaginasAmarillasMerida -c Release -r win-x64 --self-contained false -o windows-dotnet/publish/win-x64`
> (that is how the release ZIP is made, via `scripts/crear-release-zip.sh`).

The code is organised identically in both versions so you can compare them piece by
piece: `Contacto`/`Contact` (data model), `Normalizador` (strips accents and
case), `LectorCsv` (reads the `;`), `Buscador` (filters) and the main
`App`/`Program` (arguments, printing, interactive mode). No external dependencies:
only the Java / .NET standard library.

## 9. GitHub ⇄ GitLab mirror and the release ZIP

The project lives on GitHub and GitLab at the same time with an **automatic
bidirectional mirror**: whatever you `git push` to one appears on the other.

- GitHub → GitLab: the `.github/workflows/espejo-gitlab.yml` workflow.
- GitLab → GitHub: the `mirror-github` job in `.gitlab-ci.yml`.
- Local safety net: `scripts/mirror-sync.sh` (with a cron job every 10 minutes it
  syncs for you). `--status` only reports the state.

The **release** (ZIP with the Java JAR and the Windows `.exe` already built) is
published on the “Releases” pages of both repositories. To build it yourself:

```sh
./scripts/crear-release-zip.sh 1.0.0   # leaves the ZIP in dist/
```

## 10. Practice exercises (didactic)

1. Search for your favourite department without accents (`urbanismo`) and then
   with capitals (`URBANISMO`). Same result?
2. List only **people** and count them. Then list the **groups**.
3. Search `centro salud`: why do several centres appear? Hint: every word must
   appear in the contact.
4. Get the `--json` output for `bomberos` and open it in an editor: what fields
   does it have?
5. Add an invented contact to the CSV (§7), run it with `--datos` pointing to a
   temporary copy and confirm it is found. Don't forget to revert the change!
6. *(Advanced)* Read `Buscador.java` and `Buscador.cs` side by side: same algorithm,
   two languages. What would you change to also match partial words
   (e.g. `popu` → “Popular”)?

## 11. FAQ

- **"It finds nothing"** → try a shorter word or drop the second word (all words
  must match). Bare `centro` finds a lot; `centro salud` only health centres.
- **"Java/.NET not found error"** → install the runtime (§2).
- **"Are the data up to date?"** → they are a snapshot of merida.es from 10/12/2026.
  For a critical number, confirm it on the official website; emergency numbers are
  112 (and in Mérida: Policía Local 092, Bomberos 080).
- **"Can I use it offline?"** → yes: the data ships inside the program.
- **"Is it official?"** → no; it is an independent helper tool using the City
  Council's public data.

---
*Guide in other languages: [Español](GUIA-DIDACTICA-ES.md) · [Euskara](GIDA-DIDAKTIKOA-EU.md) · [Asturianu](GUIA-DIDACTICA-AST.md)*
