# Gida didaktikoa — Meridako Udaletxearen orri horiak

> Programaren erabilera, probak eta hedapena pausoz pauso ikasteko gida.
> **Hasiberrientzat** pentsatua: atal bakoitza ordenan jarraitu daiteke eta
> komando guztiek idatzita dauden bezala funtzionatzen dute.
>
> 🌐 Biltegiak: [GitHub](https://github.com/BENDER35/paginas-amarillas-ayuntamiento-merida)
> · [GitLab (ispilu)](https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-merida)

## 1. Zer da programa hau?

**Meridako Udaletxearen** (Extremadura) orri hori txikia da. Webgunean telefonoen
bila ibili beharrean, hitz bat idazten duzu —`policia`, `turismo`, `osuna`— eta
berehala ikusten duzu bilatzen duzunaren telefonoa, emaila, helbidea eta kargua.

Webgune ofizialetik (<https://merida.es>, 2026/12/10ean kontsultatua) ateratako
**100 benetako kontaktu** ditu:

| Mota | Zer den | Adibideak |
|---|---|---|
| `servicio` | Udal ordezkaritzak eta bulegoak | Erregistro Orokorra, Hirigintza, Turismoa, Tokiko Polizia |
| `persona` | Erreferentziazko pertsonak (kargu publikoa) | Alkatea, zinegotzi ordezkariak, bozeramaileak |
| `grupo` | Udal taldeak | PSOE, PP, Vox, X Mérida, Unidas por Mérida taldeak |
| `telefono` | Intereseko telefonoak | Suhiltzaileak, osasun-zentroak, autobusak, 112… |

Funtzioetan **berdinak diren bi bertsio** daude; aukeratu zure sistemaren arabera:

- 🐧 **Linux → Java** (`java/` karpeta): Javarentzat bakarrik beharrezkoa den JAR bakar bat.
- 🪟 **Windows → .NET** (`windows-dotnet/` karpeta): `.exe` fitxategia
  ([.NET 8 edo berriagoa](https://dotnet.microsoft.com/download) behar du; releasearen
  ZIPak konpilatutako `.exe`-a jadanik dakar).

## 2. Baldintzak

| Bertsioa | Behar duzuna | Nola egiaztatu |
|---|---|---|
| Java (Linux) | Java 17 edo berriagoa | `java -version` |
| .NET (Windows) | .NET 8 edo berriagoa (SDK konpilatzeko, runtimea bakarrik `.exe`-a erabiltzeko) | `dotnet --version` |

Ordenagailu gehienek jadanik instalatuta dute. Ez baduzu, deskargatu goiko
esteketatik (Linuxen sistemaren paketea nahikoa izaten da, adib. Debian/Ubuntun
`sudo apt install default-jre`).

## 3. Lehen urratsak (5 minutu)

Deskonprimitu releaseko ZIPa (edo klonatu biltegia) eta sartu karpetan.

**Linux (Java):**

```sh
./java/ejecutar.sh policia
```

Lehen aldiz programak bere kabuz konpilaratzen du eta ondoren bilatzen du. Honelakoa ikusiko duzu:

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

**Windows (.NET):** ireki PowerShell edo CMD `windows-dotnet` karpetan eta exekutatu:

```bat
.\ejecutar.bat policia
```

edo zuzenean konpilatuta dagoen exekutagarria:

```bat
publish\win-x64\PaginasAmarillasMerida.exe policia
```

## 4. Nola bilatu: aukerak banan-banan

Gakoa: **ez du axola azentuarekin edo azenturik gabe, maiuskulekin edo
minuskulekin idazten baduzu**. `policia`, `POLICÍA` eta `Policia` gauza bera aurkitzen dute.

| Zer nahi dut… | Komandoa (Java) | Komandoa (.NET Windows) |
|---|---|---|
| Hitz bat bilatu | `./java/ejecutar.sh policia` | `.\ejecutar.bat policia` |
| Hitz bat baino gehiago (guztiek agertu behar dute) | `./java/ejecutar.sh centro salud` | `.\ejecutar.bat centro salud` |
| Pertsonak bakarrik | `./java/ejecutar.sh --tipo persona osuna` | `.\ejecutar.bat --tipo persona osuna` |
| Udal zerbitzuak bakarrik | `./java/ejecutar.sh --tipo servicio turismo` | `.\ejecutar.bat --tipo servicio turismo` |
| Kategoriaren arabera iragazi | `./java/ejecutar.sh --categoria seguridad --telefono` | `.\ejecutar.bat --categoria seguridad --telefono` |
| Guztia ikusi | `./java/ejecutar.sh --listar` | `.\ejecutar.bat --listar` |
| Beste programentzako irteera (JSON) | `./java/ejecutar.sh --json bomberos` | `.\ejecutar.bat --json bomberos` |
| CSV taula irteera | `./java/ejecutar.sh --csv --tipo grupo` | `.\ejecutar.bat --csv --tipo grupo` |
| Laguntza / bertsioa | `./java/ejecutar.sh --ayuda` · `--version` | `.\ejecutar.bat --ayuda` · `--version` |

- `--tipo`: `persona`, `servicio`, `grupo` edo `telefono`.
- `--telefono` (baita `--solo-telefono` ere): telefonorik gabeko kontaktuak baztertzen ditu
  (erreferentziazko pertsona batzuek email publikoa bakarrik dute).
- `--datos <bidea>`: beste datu-fitxategi bat erabiltzen du (ikus 7. atala).
- Forma laburrek ere funtzionatzen dute: `--buscar policia` eta `-b policia`.
- **Irteera-kodea:** `0` zerbait aurkitzen badu, `1` ezer ez badu. Scriptetan erabilgarria:
  `programa buscado || echo "ez dago"`.

### Elkarrekintza-modua

Programak **argudiorik gabe** exekutatzen baduzu, elkarrekintza-moduan sartzen da:
idatzi hitz bat, sakatu Sartu eta ikusi emaitza; idatzi `salir` amaitzeko.

```
./java/ejecutar.sh
> turismo
...
> salir
```

## 5. Adibide gidatuak

**«Nor da alkatea eta nola idatzi diezaioket?»**

```sh
./java/ejecutar.sh --tipo persona osuna
# 1. [persona] Antonio Rodríguez Osuna — Alcalde de Mérida — alcaldia@merida.es
```

**«Suhiltzaileen telefonoa behar dut»**

```sh
./java/ejecutar.sh 112        # Larrialdiak
./java/ejecutar.sh bomberos   # 924372861 (zuzena) · 080 (larrialdia)
```

**«Nor dabil Hezkuntzaren ardurapean?»**

```sh
./java/ejecutar.sh --tipo persona educacion
# Susana Fajardo Bautista — Concejala delegada de Educación…
```

**«Emidazu Segurtasuneko telefono guztiak»**

```sh
./java/ejecutar.sh --categoria seguridad --telefono
```

**«Pasatu udal taldeak kalkulu-orri batera»**

```sh
./java/ejecutar.sh --csv --tipo grupo > grupos.csv
```

## 6. Dena funtzionatzen duela egiaztatzea (probak)

Proiektuak proba automatikoen bateria dakar:

```sh
./scripts/probar-todo.sh        # Linux / macOS
scripts\probar-todo.bat         # Windows (.NET bakarrik)
```

Bi bertsioek konpilatzen dutela eta bilaketa gakoek espero dena ematen dutela
egiaztatzen du (22 egiaztapen). Datuak edo kodea aldatzen duzunean, exekutatu
ezein konfiantzarik izan aurretik. GitHuben eta GitLaben bakoitzean ere bere
kabuz exekutatzen da (`probar.yml` eta `.gitlab-ci.yml`).

## 7. Kontaktuak gehitzea edo zuzentzea

Guztia testu-fitxategi bakarrean bizi da: **`datos/contactos.csv`**
(`;` bereizlea, Espainiako Excelek erabiltzen duena). Lerro bakoitza kontaktu
bat da, 10 zutaberekin:

```
id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas
```

Adibidea lerro berri baterako:

```
101;servicio;Punto de Información Juvenil;Información para jóvenes;924000000;juventud@merida.es;Calle Ejemplo, 1. Mérida;https://merida.es;Educación;Oficina abierta en horario de mañana
```

1. Gehitu lerroa `id` berri batekin.
2. Testuak `;` badu, jarri komatxo artean: `"...;..."`.
3. Exekutatu `./scripts/probar-todo.sh` — errenkada bat gehitu baduzu, eguneratu
   espero den kopurua (`100`) scriptan eta gida honetan.

Programek `contactos.csv` bilatzen dute ordena honetan: `--datos` aukera,
`PAGINAS_AMARILLAS_DATOS` ingurune-aldagaia, zauden tokiko edo programaren
ondoko `datos/` karpeta… eta ezbadute aurkitzen, JARaren eta `.exe`-aren
barruan bidaiatzen duen **txertatutako kopia** erabiltzen dute. Horregatik
exekutagarriak bakarrik beste karpeta batera kopiaturik ere funtzionatzen du.

## 8. Iturburu-kodetik konpilatzea

**Java (Linux):**

```sh
cd java && ./build.sh    # paginas-amarillas.jar sortzen du
```

**Windows (.NET) — .NET SDKa behar duzu:**

```bat
cd windows-dotnet
publicar.bat             REM publish\win-x64\PaginasAmarillasMerida.exe sortzen du
```

> Linux/macOS-etik ere argitara dezakezu Windows `.exe`-a:
> `dotnet publish windows-dotnet/PaginasAmarillasMerida -c Release -r win-x64 --self-contained false -o windows-dotnet/publish/win-x64`
> (horrela egiten da releaseko ZIPa, `scripts/crear-release-zip.sh` bidez).

Kodea bi bertsioetan berdin antolatua dago, zatiz zati alderatzeko:
`Contacto` (datu-eredua), `Normalizador` (azentuak eta maiuskulak kentzen ditu),
`LectorCsv` (`;`-a irakurtzen du), `Buscador` (iragazten du) eta `App`/`Program`
nagusia (argumentuak, inprimaketa eta elkarrekintza-modua). Kanpoko
mendekotasunik gabe: Java / .NET liburutegi estandarra bakarrik.

## 9. GitHub ⇄ GitLab ispiluza eta releaseko ZIPa

Proiektua GitHuben eta GitLaben bizi da aldi berean, **bi noranzkoko ispilu
automatiko** batekin: batean `git push` egiten duzuna bestean agertzen da.

- GitHub → GitLab: `.github/workflows/espejo-gitlab.yml` lan-fluxua.
- GitLab → GitHub: `.gitlab-ci.yml`-ko `mirror-github` lana.
- Tokiko segurtasun-sarea: `scripts/mirror-sync.sh` (10 minuturo cron batekin
  sinkronizatzen du zuk gogoratu beharrik gabe). `--status`-k egoera bakarrik erakusten du.

**Releasea** (Java JARa eta Windows `.exe`-a konpilatuta dituen ZIPa) bi
biltegietako «Releases» orrietan argitaratzen da. Zeuk sortzeko:

```sh
./scripts/crear-release-zip.sh 1.0.0   # ZIPa dist/-n uzten du
```

## 10. Praktikarako ariketak (didaktikoak)

1. Bilatu zure ordezkaritza gogokoena azenturik gabe (`urbanismo`) eta gero
   maiuskulekin (`URBANISMO`). Emaitza bera al da?
2. Zerrendatu **pertsonak** bakarrik eta kontatu zenbat diren. Gero zerrendatu **taldeak**.
3. Bilatu `centro salud`: zergatik agertzen dira hainbat zentro? Pistak: hitz
   guztiek kontaktuan agertu behar dute.
4. `bomberos`-en `--json` irteera lortu eta ireki editore batean: zein eremu ditu?
5. Asmatutako kontaktu bat gehitu CSVra (7. atala), exekutatu `--datos` aldi baterako
   kopia batera apuntatuz eta egiaztatu aurkitzen duela. Ez ahaztu aldaketa
   lehengoratzea!
6. *(Aurreratua)* Irakurri `Buscador.java` eta `Buscador.cs` alboz albo:
   algoritmo bera bi hizkuntzatan. Zer aldatuko zenuke hitz-zatiak ere
   bat etortzeko (adib. `popu` → «Popular»)?

## 11. Maiz egiten diren galderak

- **«Ez du ezer aurkitzen»** → probatu hitz laburrago batekin edo bigarren hitza
  kenduz (guztiek bat etorri behar dute). `centro` bakarrik asko aurkitzen du;
  `centro salud`-ek osasun-zentroak bakarrik aurkitzen ditu.
- **«Java/.NET ez da aurkitzen errore»** → instalatu runtimea (2. atala).
- **«Datuak egunean al daude?»** → merida.es-en 2026/12/10eko argazki bat dira.
  Telefonogarrantzitsu baterako, baieztatu web ofizialean; larrialdi-zenbakiak
  112 dira (eta Meridan: Tokiko Polizia 092, Suhiltzaileak 080).
- **«Internetik gabe erabil al dezaket?»** → bai: datuak programaren barruan doaz.
- **«Ofiziala al da?»** → ez; Udaletxearen datu publikoekin egindako laguntza-tresna
  independentea da.

---
*Gida beste hizkuntzetan: [Español](GUIA-DIDACTICA-ES.md) · [English](DIDACTIC-GUIDE-EN.md) · [Asturianu](GUIA-DIDACTICA-AST.md)*
