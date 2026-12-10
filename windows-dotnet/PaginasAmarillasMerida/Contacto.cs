namespace PaginasAmarillasMerida;

/// <summary>Un contacto del Ayuntamiento de Mérida (servicio, persona, grupo o teléfono de interés).</summary>
public sealed record Contacto(
    string Id, string Tipo, string Nombre, string Cargo, string Telefono,
    string Email, string Direccion, string Web, string Categoria, string Notas)
{
    /// <summary>Texto completo normalizado sobre el que se busca (sin acentos, en minúsculas).</summary>
    public string TextoBuscable() =>
        Normalizador.Normalizar(string.Join(" ", Id, Tipo, Nombre, Cargo, Telefono, Email, Direccion, Web, Categoria, Notas));
}
