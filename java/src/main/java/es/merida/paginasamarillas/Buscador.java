package es.merida.paginasamarillas;

import java.util.List;
import java.util.stream.Collectors;

/** Búsqueda insensible a acentos y mayúsculas. Todas las palabras buscadas deben aparecer. */
final class Buscador {
    private Buscador() { }

    static List<Contacto> buscar(List<Contacto> contactos, String texto,
                                   String tipo, String categoria, boolean soloConTelefono) {
        String textoNorm = Normalizador.normalizar(texto == null ? "" : texto);
        String tipoNorm = Normalizador.normalizar(tipo == null ? "" : tipo);
        String categoriaNorm = Normalizador.normalizar(categoria == null ? "" : categoria);
        String[] palabras = textoNorm.isEmpty() ? new String[0] : textoNorm.split(" ");
        return contactos.stream()
                .filter(c -> tipoNorm.isEmpty() || Normalizador.normalizar(c.tipo()).equals(tipoNorm))
                .filter(c -> categoriaNorm.isEmpty()
                        || Normalizador.normalizar(c.categoria()).contains(categoriaNorm))
                .filter(c -> !soloConTelefono || !c.telefono().isBlank())
                .filter(c -> {
                    String haystack = c.textoBuscable();
                    for (String palabra : palabras) {
                        if (!haystack.contains(palabra)) {
                            return false;
                        }
                    }
                    return true;
                })
                .collect(Collectors.toList());
    }
}
