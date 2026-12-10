using System.Globalization;
using System.Text;
using System.Text.RegularExpressions;

namespace PaginasAmarillasMerida;

/// <summary>Utilidades para buscar sin distinguir mayúsculas ni acentos (policia = policía).</summary>
public static partial class Normalizador
{
    public static string Normalizar(string? texto)
    {
        if (string.IsNullOrWhiteSpace(texto))
        {
            return "";
        }
        string descompuesto = texto.Normalize(NormalizationForm.FormD);
        var sb = new StringBuilder();
        foreach (char c in descompuesto)
        {
            if (CharUnicodeInfo.GetUnicodeCategory(c) != UnicodeCategory.NonSpacingMark)
            {
                sb.Append(c);
            }
        }
        string sinAcentos = sb.ToString().ToLowerInvariant();
        return Regex.Replace(sinAcentos.Trim(), @"\s+", " ");
    }
}
