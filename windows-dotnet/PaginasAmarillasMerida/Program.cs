using System.Reflection;

namespace PaginasAmarillasMerida;

/// <summary>
/// Páginas Amarillas del Ayuntamiento de Mérida (versión .NET para Windows).
/// Busca servicios, personas de referencia, grupos municipales y teléfonos de interés.
/// </summary>
public static class Program
{
    public const string Nombre = "Páginas Amarillas del Ayuntamiento de Mérida";
    public const string Version = "1.0.0";

    public static int Main(string[] args)
    {
        try
        {
            return Ejecutar(args);
        }
        catch (FileNotFoundException e)
        {
            Console.Error.WriteLine(e.Message);
            return 2;
        }
        catch (Exception e)
        {
            Console.Error.WriteLine("Error: " + e.Message);
            return 2;
        }
    }

    private static int Ejecutar(string[] args)
    {
        var texto = new System.Text.StringBuilder();
        string tipo = "", categoria = "", rutaDatos = "";
        bool soloTelefono = false, json = false, csv = false, listar = false;

        for (int i = 0; i < args.Length; i++)
        {
            string arg = args[i];
            string? valorIgual = arg.Contains('=') ? arg[(arg.IndexOf('=') + 1)..] : null;
            string clave = valorIgual != null ? arg[..arg.IndexOf('=')] : arg;

            string Siguiente()
            {
                if (!string.IsNullOrEmpty(valorIgual)) return valorIgual;
                if (i + 1 >= args.Length)
                {
                    Console.Error.WriteLine("Falta el valor de la opción anterior.");
                    Environment.Exit(2);
                }
                return args[++i];
            }

            switch (clave)
            {
                case "--help":
                case "-h":
                case "--ayuda":
                    ImprimirAyuda();
                    return 0;
                case "--version":
                case "-v":
                    Console.WriteLine($"{Nombre} {Version} (.NET / Windows)");
                    return 0;
                case "--json": json = true; break;
                case "--csv": csv = true; break;
                case "--telefono":
                case "--solo-telefono": soloTelefono = true; break;
                case "--listar":
                case "--lista":
                case "--all":
                case "--todos": listar = true; break;
                case "--buscar":
                case "-b": texto.Append(Siguiente()).Append(' '); break;
                case "--tipo": tipo = Siguiente(); break;
                case "--categoria": categoria = Siguiente(); break;
                case "--datos": rutaDatos = Siguiente(); break;
                default:
                    if (clave.StartsWith("-"))
                    {
                        Console.Error.WriteLine("Opción desconocida: " + arg + " (prueba --ayuda)");
                        return 2;
                    }
                    texto.Append(arg).Append(' ');
                    break;
            }
        }

        List<Contacto> contactos = Cargar(rutaDatos);
        string busqueda = texto.ToString().Trim();

        if (busqueda.Length == 0 && !listar && tipo.Length == 0 && categoria.Length == 0 && !json && !csv)
        {
            Console.WriteLine(Nombre + " — escribe un texto y pulsa Intro (salir para terminar)");
            while (true)
            {
                Console.Write("> ");
                string? linea = Console.ReadLine();
                if (linea == null) return 0;
                linea = linea.Trim();
                if (linea.Equals("salir", StringComparison.OrdinalIgnoreCase) ||
                    linea.Equals("exit", StringComparison.OrdinalIgnoreCase)) return 0;
                var res = Buscador.Buscar(contactos, linea, "", "", false);
                ImprimirTexto(res, linea);
            }
        }

        var resultados = listar
            ? Buscador.Buscar(contactos, "", tipo, categoria, soloTelefono)
            : Buscador.Buscar(contactos, busqueda, tipo, categoria, soloTelefono);

        if (json) ImprimirJson(resultados);
        else if (csv) ImprimirCsv(resultados);
        else ImprimirTexto(resultados, busqueda);

        return resultados.Count == 0 ? 1 : 0;
    }

    private static List<Contacto> Cargar(string rutaDatos)
    {
        var candidatos = new List<string>();
        if (!string.IsNullOrWhiteSpace(rutaDatos)) candidatos.Add(rutaDatos);
        string env = Environment.GetEnvironmentVariable("PAGINAS_AMARILLAS_DATOS") ?? "";
        if (!string.IsNullOrWhiteSpace(env)) candidatos.Add(env);
        candidatos.Add(Path.Combine("datos", "contactos.csv"));
        candidatos.Add("contactos.csv");
        candidatos.Add(Path.Combine("..", "datos", "contactos.csv"));

        // Subir niveles desde el ejecutable (bin/Debug/net8.0 → raíz del repo)
        string dirBase = AppContext.BaseDirectory;
        string? dir = dirBase;
        for (int k = 0; k < 7 && dir != null; k++)
        {
            candidatos.Add(Path.Combine(dir, "datos", "contactos.csv"));
            candidatos.Add(Path.Combine(dir, "contactos.csv"));
            dir = Directory.GetParent(dir)?.FullName;
        }

        foreach (string ruta in candidatos)
        {
            if (File.Exists(ruta))
            {
                using var lector = new StreamReader(File.OpenRead(ruta), System.Text.Encoding.UTF8);
                return LectorCsv.Leer(lector);
            }
        }

        // Último recurso: datos incrustados en el ejecutable
        Assembly ensamblado = Assembly.GetExecutingAssembly();
        string? recurso = ensamblado.GetManifestResourceNames()
            .FirstOrDefault(n => n.EndsWith("contactos.csv", StringComparison.OrdinalIgnoreCase));
        if (recurso != null)
        {
            using var stream = ensamblado.GetManifestResourceStream(recurso)!;
            using var lector = new StreamReader(stream, System.Text.Encoding.UTF8);
            return LectorCsv.Leer(lector);
        }

        throw new FileNotFoundException(
            "No se encontró datos/contactos.csv. Usa --datos <ruta> o ejecuta desde la carpeta del proyecto.");
    }

    private static void ImprimirTexto(List<Contacto> resultados, string busqueda)
    {
        Console.WriteLine(Nombre);
        if (!string.IsNullOrEmpty(busqueda)) Console.WriteLine("Búsqueda: " + busqueda);
        Console.WriteLine("Resultados: " + resultados.Count);
        Console.WriteLine();
        int n = 1;
        foreach (var c in resultados)
        {
            Console.WriteLine($"{n++}. [{c.Tipo}] {c.Nombre}");
            Campo("Cargo", c.Cargo);
            Campo("Teléfono", c.Telefono);
            Campo("Email", c.Email);
            Campo("Dirección", c.Direccion);
            Campo("Web", c.Web);
            Campo("Categoría", c.Categoria);
            Campo("Notas", c.Notas);
            Console.WriteLine();
        }
        Console.WriteLine(resultados.Count == 0
            ? "Sin resultados. Prueba con otra palabra (ej.: policia, educacion, osuna)."
            : "Fuente: merida.es (Delegaciones, Teléfonos de interés y Corporación municipal).");
    }

    private static void Campo(string etiqueta, string valor)
    {
        if (!string.IsNullOrWhiteSpace(valor)) Console.WriteLine("   " + etiqueta + ": " + valor);
    }

    private static void ImprimirJson(List<Contacto> resultados)
    {
        Console.WriteLine("[");
        for (int i = 0; i < resultados.Count; i++)
        {
            var c = resultados[i];
            Console.WriteLine(
                $"  {{\"id\":\"{Esc(c.Id)}\",\"tipo\":\"{Esc(c.Tipo)}\",\"nombre\":\"{Esc(c.Nombre)}\"," +
                $"\"cargo\":\"{Esc(c.Cargo)}\",\"telefono\":\"{Esc(c.Telefono)}\",\"email\":\"{Esc(c.Email)}\"," +
                $"\"direccion\":\"{Esc(c.Direccion)}\",\"web\":\"{Esc(c.Web)}\",\"categoria\":\"{Esc(c.Categoria)}\"," +
                $"\"notas\":\"{Esc(c.Notas)}\"}}{(i + 1 < resultados.Count ? "," : "")}");
        }
        Console.WriteLine("]");
    }

    private static void ImprimirCsv(List<Contacto> resultados)
    {
        Console.WriteLine("id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas");
        foreach (var c in resultados)
        {
            Console.WriteLine(string.Join(";", EscCsv(c.Id), EscCsv(c.Tipo), EscCsv(c.Nombre), EscCsv(c.Cargo),
                EscCsv(c.Telefono), EscCsv(c.Email), EscCsv(c.Direccion), EscCsv(c.Web), EscCsv(c.Categoria), EscCsv(c.Notas)));
        }
    }

    private static string Esc(string? s) =>
        (s ?? "").Replace("\\", "\\\\").Replace("\"", "\\\"").Replace("\n", " ").Replace("\r", " ");

    private static string EscCsv(string? s)
    {
        s ??= "";
        return s.Contains(';') || s.Contains('"') ? "\"" + s.Replace("\"", "\"\"") + "\"" : s;
    }

    private static void ImprimirAyuda()
    {
        Console.WriteLine($"{Nombre} {Version} (.NET · Windows)");
        Console.WriteLine("""
                Uso:
                  PaginasAmarillasMerida.exe [texto] [opciones]
                  PaginasAmarillasMerida.exe --buscar policia --tipo servicio
                  PaginasAmarillasMerida.exe --tipo persona osuna
                  PaginasAmarillasMerida.exe --categoria seguridad --telefono
                  PaginasAmarillasMerida.exe --listar --json

                Opciones:
                  --buscar, -b <texto>     Texto a buscar (también posicional). Sin acentos: policia vale.
                  --tipo <tipo>            persona | servicio | grupo | telefono
                  --categoria <texto>      Filtra por categoría (ej.: Salud, Seguridad, Educación)
                  --telefono               Solo contactos con teléfono
                  --listar                 Lista todo (con los filtros indicados)
                  --json                   Salida en JSON
                  --csv                    Salida en CSV (;)
                  --datos <ruta>           Ruta a contactos.csv (o var. PAGINAS_AMARILLAS_DATOS)
                  --version                Muestra la versión
                  --help, --ayuda          Esta ayuda

                Sin argumentos entra en modo interactivo. Código de salida: 0 si hay resultados, 1 si no.
                Datos: Ayuntamiento de Mérida (https://merida.es) — Delegaciones, Teléfonos de interés, Corporación.
                """);
    }
}
