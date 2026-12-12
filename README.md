# Páginas Amarillas del Ayuntamiento de Mérida

> Buscador de **datos de contacto** (teléfonos, emails, direcciones) y de **personas de
> referencia** (alcalde, concejalías delegadas y grupos municipales) del
> **Ayuntamiento de Mérida** (Extremadura), con **100 contactos** reales extraídos de
> [merida.es](https://merida.es).
>
> 🌐 GitHub: <https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida>
> 🦊 GitLab (espejo bidireccional): <https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida>

|  | 🇪🇸 Español | 🇬🇧 English | 🇪🇺 Euskara | 🇦🇸 Asturianu (bable) |
|---|---|---|---|---|
| **Guía didáctica** | [Guía didáctica (ES)](docs/GUIA-DIDACTICA-ES.md) | [Didactic guide (EN)](docs/DIDACTIC-GUIDE-EN.md) | [Gida didaktikoa (EU)](docs/GIDA-DIDAKTIKOA-EU.md) | [Guía didáctica (AST)](docs/GUIA-DIDACTICA-AST.md) |

---

## 🇪🇸 Español

Programa para **buscar en segundos** a quién llamar o escribir en el Ayuntamiento de Mérida:
delegaciones (Registro, Urbanismo, Turismo…), personas de referencia del equipo de gobierno
y de la corporación (con su cargo y email), grupos municipales y teléfonos de interés
(policía, bomberos, centros de salud, autobuses…).

- **Sin acentos da igual:** escribe `policia` y encuentra «Policía Local».
- Hay **dos versiones con idéntico funcionamiento**:
  - 🐧 **Linux → Java** (`java/`): un solo JAR, sin dependencias (`java -jar paginas-amarillas.jar policia`).
  - 🪟 **Windows → .NET** (`windows-dotnet/`): ejecutable `PaginasAmarillasMerida.exe`
    (compilable con `publicar.bat`, necesita .NET 8 o superior; el ZIP de la release ya lo trae publicado).
- Los datos (`datos/contactos.csv`, 100 filas) **viajan incrustados** en ambos programas:
  funcionan aunque los copies sueltos a otra carpeta.

**Inicio rápido**

```sh
# Linux (Java)
./java/ejecutar.sh policia
./java/ejecutar.sh --tipo persona osuna          # el alcalde
./java/ejecutar.sh --categoria seguridad --telefono

# Windows (.NET)  — en PowerShell o CMD, dentro de windows-dotnet\
.\ejecutar.bat policia
.\ejecutar.bat --tipo persona osuna
```

Sin argumentos entra en **modo interactivo** (escribes y buscas, `salir` para terminar).
Opciones: `--tipo persona|servicio|grupo|telefono`, `--categoria <texto>`, `--telefono`,
`--listar`, `--json`, `--csv`, `--datos <ruta>`, `--version`, `--ayuda`.
Exit code `0` si hay resultados, `1` si no hay.

**Probar que todo funciona:** `./scripts/probar-todo.sh` (Linux/macOS) o
`scripts\probar-todo.bat` (Windows). Incluye 22 comprobaciones y la paridad Java/.NET.

**Datos:** fuente oficial <https://merida.es> — páginas «Delegaciones del Ayuntamiento»,
«Teléfonos de interés» y «Corporación Municipal» (consultado el 10/12/2026).
Es un proyecto independiente, no oficial.

---

## 🇬🇧 English

Search engine for **contact details** (phone numbers, emails, addresses) and **reference
people** (mayor, delegated councillors and municipal groups) of the **Mérida City Council**
(Extremadura, Spain), with **100 real contacts** from [merida.es](https://merida.es).

- **It doesn't matter if you skip accents:** type `policia` and find “Policía Local”.
- **Two versions with identical behaviour:**
  - 🐧 **Linux → Java** (`java/`): a single dependency-free JAR.
  - 🪟 **Windows → .NET** (`windows-dotnet/`): `PaginasAmarillasMerida.exe` (.NET 8+;
    the release ZIP already contains it built).
- The data (`datos/contactos.csv`, 100 rows) is **embedded** in both programs.

**Quick start**

```sh
./java/ejecutar.sh policia
./java/ejecutar.sh --tipo persona osuna
```

See the [Didactic guide (EN)](docs/DIDACTIC-GUIDE-EN.md).

---

## 🇪🇺 Euskara

**Meridako Udaletxearen** (Extremadura) **harremanetarako datuak** (telefonoak, emailak,
helbideak) eta **erreferentziazko pertsonak** (alkatea, zinegotzi ordezkariak eta udal
taldeak) bilatzeko programa, [merida.es](https://merida.es)-tik ateratako **100 benetako
kontakturekin**.

- **Akzenturik gabe ere funtzionatzen du:** idatzi `policia` eta aurkituko du «Policía Local».
- Bi bertsio, funtzionamendu berarekin: 🐧 **Linux → Java** (JAR bakar bat) eta
  🪟 **Windows → .NET** (`PaginasAmarillasMerida.exe`, .NET 8+).
- Datuak bi programekin batera doaz **txertatuta**.

Ikus [Gida didaktikoa (EU)](docs/GIDA-DIDAKTIKOA-EU.md).

---

## 🇦🇸 Asturianu (bable)

Programa pa **buscar los datos de contautu** (teléfonos, correos, direiciones) y les
**persones de referencia** (alcalde, conceyalíes delegaes y grupos municipales) del
**Conceyu de Mérida** (Estremadura), con **100 contautos reales** de
[merida.es](https://merida.es).

- **Nun importa si te dexes los acentos:** escribe `policia` y atopa «Policía Local».
- Dos versiones col mesmu funcionamientu: 🐧 **Linux → Java** (un solu JAR) y
  🪟 **Windows → .NET** (`PaginasAmarillasMerida.exe`, .NET 8+).
- Los datos van **inxertaos** nos dos programes.

Ve la [Guía didáctica (AST)](docs/GUIA-DIDACTICA-AST.md).

---

## Estructura / Structure

```
datos/contactos.csv              100 contactos (servicio/persona/grupo/telefono)
java/                            Versión Linux (Java, sin dependencias)
  src/main/java/es/merida/paginasamarillas/   App, Buscador, LectorCsv, Contacto, Normalizador
  build.sh / ejecutar.sh         Compila el JAR / lo ejecuta (lo compila si falta)
windows-dotnet/                  Versión Windows (.NET 8)
  PaginasAmarillasMerida/        Program.cs, Buscador.cs, LectorCsv.cs, Contacto.cs, Normalizador.cs
  publicar.bat / ejecutar.bat    Publica el .exe win-x64 / lo ejecuta
scripts/
  probar-todo.sh / .bat          Batería de pruebas (22 comprobaciones)
  mirror-sync.sh                 Espejo local bidireccional GitHub <-> GitLab (para cron)
  crear-release-zip.sh           Genera el ZIP de la release (JAR + .exe en dist/)
docs/                            Guías didácticas ES / EN / EU / AST
.github/workflows/probar.yml     CI en GitHub: pruebas
.github/workflows/espejo-gitlab.yml   Espejo automático GitHub -> GitLab
.gitlab-ci.yml                   CI en GitLab: pruebas + espejo GitLab -> GitHub
```

## Espejo bidireccional GitHub ⇄ GitLab / Bidirectional mirror

- **GitHub → GitLab:** workflow `espejo-gitlab.yml` (en cada push a `main` y tags `v*`
  empuja a GitLab con el secret `GITLAB_TOKEN`).
- **GitLab → GitHub:** job `mirror-github` de `.gitlab-ci.yml` (variable `GH_PUSH_TOKEN`).
- Empujar un commit que ya existe en el otro lado no genera evento nuevo («Everything
  up-to-date»), así que los dos espejos **no entran en bucle**.
- **Respaldo local:** `scripts/mirror-sync.sh` (por cron, p. ej. cada 10 min) sincroniza
  `main` y las tags en ambos sentidos; `--status` solo informa del estado.
  En esta máquina está instalado en el crontab (cada 10 minutos).
- Verificado: un push en GitHub aparece en GitLab (workflow, OK) y un push en GitLab
  aparece en GitHub (vía `mirror-sync.sh`, OK) — 10/12/2026.
- ⚠️ Nota: el job de CI de GitLab puede quedar en `ci_quota_exceeded` si el espacio de
  nombres agota sus minutos gratuitos de GitLab.com (ocurrió el 10/12/2026). El YAML es
  válido y la variable `GH_PUSH_TOKEN` está configurada; mientras tanto, el cron local
  garantiza el espejo en ambos sentidos.

## Licencia / License

MIT — ver [LICENSE](LICENSE). Datos: Ayuntamiento de Mérida (merida.es), uso informativo.
Proyecto independiente sin afiliación oficial con el Ayuntamiento.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`windows-dotnet/PaginasAmarillasMerida/PaginasAmarillasMerida.csproj`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-merida.cmd` / `windows/paginas-amarillas-ayuntamiento-merida.ps1`, o el proyecto .NET: `windows-dotnet/PaginasAmarillasMerida/PaginasAmarillasMerida.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-merida.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-merida.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-merida.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-merida.sh` | `bash termux/paginas-amarillas-ayuntamiento-merida.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-merida.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-merida.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
