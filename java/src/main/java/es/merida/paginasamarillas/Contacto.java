package es.merida.paginasamarillas;

/** Un contacto del Ayuntamiento de Mérida (servicio, persona, grupo o teléfono de interés). */
public record Contacto(String id, String tipo, String nombre, String cargo, String telefono,
                       String email, String direccion, String web, String categoria, String notas) {

    /** Texto completo normalizado sobre el que se busca (sin acentos, en minúsculas). */
    String textoBuscable() {
        return Normalizador.normalizar(String.join(" ", id, tipo, nombre, cargo, telefono,
                email, direccion, web, categoria, notas));
    }
}
