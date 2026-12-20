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

---

## Aviso legal

- **Carácter no oficial:** Este proyecto es una iniciativa ciudadana e informativa, sin vinculación con la administración, organismo o empresa cuyos datos se recopilan. No es un canal oficial de atención ni de tramitación.
- **Veracidad y actualización:** Los datos proceden de fuentes públicas y oficiales cuando así se indica, pero pueden contener errores o quedar desactualizados sin previo aviso. Verifica siempre la información en la fuente oficial antes de cualquier uso oficial o relevante.
- **Datos personales:** Solo se incluyen datos de contacto públicos (cargos, teléfonos de centralita/servicios y webs institucionales). Si eres una persona afectada y quieres solicitar la corrección, actualización o eliminación de tus datos, abre un *issue* en este repositorio o contacta con la persona titular del proyecto. El tratamiento se realiza conforme al Reglamento (UE) 2016/679 (RGPD) y la Ley Orgánica 3/2018 (LOPDGDD).
- **Propiedad intelectual y reutilización:** El código se distribuye bajo la licencia indicada en `LICENSE`, si existe. Los datos y contenidos de terceros pertenecen a sus respectivos titulares y deben reutilizarse respetando las condiciones publicadas por cada fuente (por ejemplo, términos de *open data* o licencia ODbL cuando proceda).
- **Responsabilidad:** La persona autora no responde del uso que se haga de la información ni de los daños derivados de decisiones tomadas basándose en ella, ni de los contenidos de los sitios enlazados. El uso de este proyecto implica aceptar este aviso.
- **Emergencias y envío de currículums:** No utilices los teléfonos, correos electrónicos ni direcciones de este directorio para casos de emergencia ni para enviar tu currículum al departamento de recursos humanos de ningún organismo o empresa. En caso de emergencia llama al 112 o contacta directamente con el servicio oficial correspondiente, y para enviar tu currículum utiliza únicamente los canales oficiales de empleo de cada organismo o empresa. Este proyecto es solo un directorio informativo y no es un canal oficial de atención, tramitación ni selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Búsqueda por correo y LinkedIn (v1.1.0, 2026-12-13)

Todas las bases de datos de esta serie aceptan búsqueda por correo electrónico y por cuenta de LinkedIn. Herramienta común sin dependencias:

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` indica el estado de cada correo (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contiene la página corporativa verificada cuando existe. Detalle por repositorio: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.

---

## Versión para Linux de bajos recursos / equipos antiguos (release aparte)

Se publica una release separada **`v2026.12.20-lowres`** pensada para equipos con pocos recursos o hardware antiguo.

### Qué incluye (cuando aplica)
- `*-lowres-linux-x86_64.zip` / `.tar.gz`: paquete portable para Linux (incluye scripts `.py`/`.sh`, `.jar` Java si existe, y datos). Funciona en PCs antiguos con Linux 32/64-bit y pocos recursos.
- `*_lowres_amd64.deb`: paquete Debian/Ubuntu (amd64) que instala el contenido en `/opt/<app>/` y un lanzador en `/usr/local/bin/`.
- Para repos con Java: se incluye JAR ejecutable (`java -jar ...`) compatible con JRE 8+ (apto para equipos antiguos).
- Para repos con Python: script ejecutable con Python 3 (sin dependencias pesadas).
- Para repos con .NET: se incluye código fuente y se recomienda la build framework-dependent para bajo consumo; binarios self-contained solo en arquitecturas soportadas.

### Recomendaciones para equipos antiguos / bajos recursos
- Linux: usar el `.deb` o el `.tar.gz` portable. Preferir el JAR/script (mínimo consumo de RAM).
- Windows antiguo: usar el `.jar` con JRE 8+ o el `.exe` si se incluye.
- Evitar ejecutar varias búsquedas en paralelo; usar `--help` para opciones de límite.
- No requiere GPU ni servicios en segundo plano.
