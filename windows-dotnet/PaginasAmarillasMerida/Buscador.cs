namespace PaginasAmarillasMerida;

/// <summary>Búsqueda insensible a acentos y mayúsculas. Todas las palabras buscadas deben aparecer.</summary>
public static class Buscador
{
    public static List<Contacto> Buscar(IEnumerable<Contacto> contactos, string texto,
        string tipo, string categoria, bool soloConTelefono)
    {
        string textoNorm = Normalizador.Normalizar(texto);
        string tipoNorm = Normalizador.Normalizar(tipo);
        string categoriaNorm = Normalizador.Normalizar(categoria);
        string[] palabras = textoNorm.Length == 0 ? Array.Empty<string>() : textoNorm.Split(' ');

        return contactos.Where(c =>
                tipoNorm.Length == 0 || Normalizador.Normalizar(c.Tipo) == tipoNorm)
            .Where(c => categoriaNorm.Length == 0 || Normalizador.Normalizar(c.Categoria).Contains(categoriaNorm))
            .Where(c => !soloConTelefono || !string.IsNullOrWhiteSpace(c.Telefono))
            .Where(c =>
            {
                string haystack = c.TextoBuscable();
                return palabras.All(p => haystack.Contains(p));
            })
            .ToList();
    }
}
