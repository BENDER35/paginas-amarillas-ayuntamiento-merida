package es.merida.paginasamarillas;

import java.text.Normalizer;
import java.util.Locale;

/** Utilidades para buscar sin distinguir mayúsculas ni acentos (policia = policía). */
final class Normalizador {
    private Normalizador() { }

    static String normalizar(String texto) {
        if (texto == null) {
            return "";
        }
        String descompuesto = Normalizer.normalize(texto, Normalizer.Form.NFD);
        String sinAcentos = descompuesto.replaceAll("\\p{Mn}+", "");
        return sinAcentos.toLowerCase(Locale.ROOT).replaceAll("\\s+", " ").trim();
    }
}
