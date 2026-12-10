package es.merida.paginasamarillas;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/**
 * Lector CSV sencillo con separador ';' (convención española).
 * Soporta campos entrecomillados con ';' y comillas dobles escapadas ("").
 * Columnas: id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas
 */
final class LectorCsv {
    private LectorCsv() { }

    static List<Contacto> leer(InputStream entrada) throws IOException {
        List<Contacto> contactos = new ArrayList<>();
        try (BufferedReader lector = new BufferedReader(new InputStreamReader(entrada, StandardCharsets.UTF_8))) {
            String linea;
            boolean primera = true;
            while ((linea = lector.readLine()) != null) {
                if (primera) { // cabecera
                    primera = false;
                    continue;
                }
                if (linea.isBlank()) {
                    continue;
                }
                List<String> campos = dividir(linea);
                while (campos.size() < 10) {
                    campos.add("");
                }
                contactos.add(new Contacto(
                        campos.get(0).trim(), campos.get(1).trim(), campos.get(2).trim(),
                        campos.get(3).trim(), campos.get(4).trim(), campos.get(5).trim(),
                        campos.get(6).trim(), campos.get(7).trim(), campos.get(8).trim(),
                        campos.get(9).trim()));
            }
        }
        return contactos;
    }

    static List<String> dividir(String linea) {
        List<String> campos = new ArrayList<>();
        StringBuilder actual = new StringBuilder();
        boolean entreComillas = false;
        for (int i = 0; i < linea.length(); i++) {
            char c = linea.charAt(i);
            if (entreComillas) {
                if (c == '"') {
                    if (i + 1 < linea.length() && linea.charAt(i + 1) == '"') {
                        actual.append('"');
                        i++;
                    } else {
                        entreComillas = false;
                    }
                } else {
                    actual.append(c);
                }
            } else if (c == '"') {
                entreComillas = true;
            } else if (c == ';') {
                campos.add(actual.toString());
                actual.setLength(0);
            } else {
                actual.append(c);
            }
        }
        campos.add(actual.toString());
        return campos;
    }
}
