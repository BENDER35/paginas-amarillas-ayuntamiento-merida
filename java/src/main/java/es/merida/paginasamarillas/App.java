package es.merida.paginasamarillas;

import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

/**
 * Páginas Amarillas del Ayuntamiento de Mérida (versión Java para Linux).
 * Busca servicios, personas de referencia, grupos municipales y teléfonos de interés.
 */
public final class App {
    static final String NOMBRE = "Páginas Amarillas del Ayuntamiento de Mérida";
    static final String VERSION = "1.0.0";

    private App() { }

    public static void main(String[] args) {
        try {
            System.exit(ejecutar(args));
        } catch (IOException e) {
            System.err.println("Error leyendo los datos: " + e.getMessage());
            System.exit(2);
        }
    }

    static int ejecutar(String[] args) throws IOException {
        StringBuilder texto = new StringBuilder();
        String tipo = "";
        String categoria = "";
        String rutaDatos = null;
        boolean soloTelefono = false;
        boolean json = false;
        boolean csv = false;
        boolean listar = false;

        for (int i = 0; i < args.length; i++) {
            String arg = args[i];
            String valorIgual = arg.contains("=") ? arg.substring(arg.indexOf('=') + 1) : null;
            String clave = valorIgual != null ? arg.substring(0, arg.indexOf('=')) : arg;
            switch (clave) {
                case "--help", "-h", "--ayuda" -> { imprimirAyuda(); return 0; }
                case "--version", "-v" -> { System.out.println(NOMBRE + " " + VERSION + " (Java)"); return 0; }
                case "--json" -> json = true;
                case "--csv" -> csv = true;
                case "--telefono", "--solo-telefono" -> soloTelefono = true;
                case "--listar", "--lista", "--all", "--todos" -> listar = true;
                case "--buscar", "-b" -> texto.append(valorO(args, valorIgual, ++i)).append(' ');
                case "--tipo" -> tipo = valorO(args, valorIgual, ++i);
                case "--categoria" -> categoria = valorO(args, valorIgual, ++i);
                case "--datos" -> rutaDatos = valorO(args, valorIgual, ++i);
                default -> {
                    if (clave.startsWith("-")) {
                        System.err.println("Opción desconocida: " + arg + " (prueba --ayuda)");
                        return 2;
                    }
                    texto.append(arg).append(' ');
                }
            }
        }

        List<Contacto> contactos = cargar(rutaDatos);
        String busqueda = texto.toString().trim();

        if (busqueda.isEmpty() && !listar && tipo.isEmpty() && categoria.isEmpty() && !json && !csv) {
            // Modo interactivo
            try (Scanner teclado = new Scanner(System.in, "UTF-8")) {
                System.out.println(NOMBRE + " — escribe un texto y pulsa Intro (salir para terminar)");
                while (true) {
                    System.out.print("> ");
                    if (!teclado.hasNextLine()) {
                        return 0;
                    }
                    String linea = teclado.nextLine().trim();
                    if (linea.equalsIgnoreCase("salir") || linea.equalsIgnoreCase("exit")) {
                        return 0;
                    }
                    List<Contacto> res = Buscador.buscar(contactos, linea, "", "", false);
                    imprimirTexto(res, linea);
                }
            }
        }

        List<Contacto> resultados = listar
                ? Buscador.buscar(contactos, "", tipo, categoria, soloTelefono)
                : Buscador.buscar(contactos, busqueda, tipo, categoria, soloTelefono);

        if (json) {
            imprimirJson(resultados);
        } else if (csv) {
            imprimirCsv(resultados);
        } else {
            imprimirTexto(resultados, busqueda);
        }
        return resultados.isEmpty() ? 1 : 0;
    }

    private static String valorO(String[] args, String valorIgual, int indice) {
        if (valorIgual != null && !valorIgual.isEmpty()) {
            return valorIgual;
        }
        if (indice >= args.length) {
            System.err.println("Falta el valor de la opción anterior.");
            System.exit(2);
        }
        return args[indice];
    }

    static List<Contacto> cargar(String rutaDatos) throws IOException {
        List<Path> candidatos = new ArrayList<>();
        if (rutaDatos != null && !rutaDatos.isBlank()) {
            candidatos.add(Path.of(rutaDatos));
        }
        String env = System.getenv("PAGINAS_AMARILLAS_DATOS");
        if (env != null && !env.isBlank()) {
            candidatos.add(Path.of(env));
        }
        candidatos.add(Path.of("datos/contactos.csv"));
        candidatos.add(Path.of("contactos.csv"));
        candidatos.add(Path.of("../datos/contactos.csv"));
        candidatos.add(Path.of("../../datos/contactos.csv"));
        // Junto al JAR (útil en la carpeta descomprimida de la release)
        try {
            Path jar = Path.of(App.class.getProtectionDomain().getCodeSource().getLocation().toURI());
            Path dirJar = Files.isDirectory(jar) ? jar : jar.getParent();
            if (dirJar != null) {
                candidatos.add(dirJar.resolve("datos/contactos.csv"));
                candidatos.add(dirJar.resolve("../datos/contactos.csv"));
                candidatos.add(dirJar.resolve("../../datos/contactos.csv"));
                candidatos.add(dirJar.resolve("contactos.csv"));
            }
        } catch (Exception ignored) {
            // sin JAR: se usan el resto de rutas o el recurso interno
        }
        for (Path ruta : candidatos) {
            if (Files.isRegularFile(ruta)) {
                try (InputStream entrada = new FileInputStream(ruta.toFile())) {
                    return LectorCsv.leer(entrada);
                }
            }
        }
        // Último recurso: datos incrustados en el JAR
        InputStream recurso = App.class.getResourceAsStream("/contactos.csv");
        if (recurso != null) {
            return LectorCsv.leer(recurso);
        }
        throw new IOException("No se encontró datos/contactos.csv. "
                + "Usa --datos <ruta> o ejecuta desde la carpeta del proyecto.");
    }

    static void imprimirTexto(List<Contacto> resultados, String busqueda) {
        System.out.println(NOMBRE);
        if (!busqueda.isEmpty()) {
            System.out.println("Búsqueda: " + busqueda);
        }
        System.out.println("Resultados: " + resultados.size());
        System.out.println();
        int n = 1;
        for (Contacto c : resultados) {
            System.out.printf("%d. [%s] %s%n", n++, c.tipo(), c.nombre());
            campo("Cargo", c.cargo());
            campo("Teléfono", c.telefono());
            campo("Email", c.email());
            campo("Dirección", c.direccion());
            campo("Web", c.web());
            campo("Categoría", c.categoria());
            campo("Notas", c.notas());
            System.out.println();
        }
        if (resultados.isEmpty()) {
            System.out.println("Sin resultados. Prueba con otra palabra (ej.: policia, educacion, osuna).");
        } else {
            System.out.println("Fuente: merida.es (Delegaciones, Teléfonos de interés y Corporación municipal).");
        }
    }

    private static void campo(String etiqueta, String valor) {
        if (valor != null && !valor.isBlank()) {
            System.out.println("   " + etiqueta + ": " + valor);
        }
    }

    static void imprimirJson(List<Contacto> resultados) {
        System.out.println("[");
        for (int i = 0; i < resultados.size(); i++) {
            Contacto c = resultados.get(i);
            System.out.printf("  {\"id\":\"%s\",\"tipo\":\"%s\",\"nombre\":\"%s\",\"cargo\":\"%s\","
                    + "\"telefono\":\"%s\",\"email\":\"%s\",\"direccion\":\"%s\",\"web\":\"%s\","
                    + "\"categoria\":\"%s\",\"notas\":\"%s\"}%s%n",
                    esc(c.id()), esc(c.tipo()), esc(c.nombre()), esc(c.cargo()), esc(c.telefono()),
                    esc(c.email()), esc(c.direccion()), esc(c.web()), esc(c.categoria()), esc(c.notas()),
                    i + 1 < resultados.size() ? "," : "");
        }
        System.out.println("]");
    }

    static void imprimirCsv(List<Contacto> resultados) {
        System.out.println("id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas");
        for (Contacto c : resultados) {
            System.out.println(String.join(";", escCsv(c.id()), escCsv(c.tipo()), escCsv(c.nombre()),
                    escCsv(c.cargo()), escCsv(c.telefono()), escCsv(c.email()), escCsv(c.direccion()),
                    escCsv(c.web()), escCsv(c.categoria()), escCsv(c.notas())));
        }
    }

    private static String esc(String s) {
        return s == null ? "" : s.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", " ").replace("\r", " ");
    }

    private static String escCsv(String s) {
        if (s == null) return "";
        return s.contains(";") || s.contains("\"") ? "\"" + s.replace("\"", "\"\"") + "\"" : s;
    }

    static void imprimirAyuda() {
        System.out.println(NOMBRE + " " + VERSION + " (Java · Linux)");
        System.out.println("""
                Uso:
                  java -jar paginas-amarillas.jar [texto] [opciones]
                  java -jar paginas-amarillas.jar --buscar policia --tipo servicio
                  java -jar paginas-amarillas.jar --tipo persona osuna
                  java -jar paginas-amarillas.jar --categoria seguridad --telefono
                  java -jar paginas-amarillas.jar --listar --json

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
                Datos: Ayuntamiento de Mérida (https://merida.es) — Delegaciones, Teléfonos de interés, Corporación.""");
    }
}
