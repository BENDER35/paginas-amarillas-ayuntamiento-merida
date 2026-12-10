namespace PaginasAmarillasMerida;

/// <summary>
/// Lector CSV sencillo con separador ';' (convención española).
/// Soporta campos entrecomillados con ';' y comillas dobles escapadas ("").
/// Columnas: id;tipo;nombre;cargo;telefono;email;direccion;web;categoria;notas
/// </summary>
public static class LectorCsv
{
    public static List<Contacto> Leer(TextReader lector)
    {
        var contactos = new List<Contacto>();
        string? linea;
        bool primera = true;
        while ((linea = lector.ReadLine()) != null)
        {
            if (primera) // cabecera
            {
                primera = false;
                continue;
            }
            if (string.IsNullOrWhiteSpace(linea))
            {
                continue;
            }
            List<string> campos = Dividir(linea);
            while (campos.Count < 10)
            {
                campos.Add("");
            }
            contactos.Add(new Contacto(
                campos[0].Trim(), campos[1].Trim(), campos[2].Trim(), campos[3].Trim(),
                campos[4].Trim(), campos[5].Trim(), campos[6].Trim(), campos[7].Trim(),
                campos[8].Trim(), campos[9].Trim()));
        }
        return contactos;
    }

    public static List<string> Dividir(string linea)
    {
        var campos = new List<string>();
        var actual = new System.Text.StringBuilder();
        bool entreComillas = false;
        for (int i = 0; i < linea.Length; i++)
        {
            char c = linea[i];
            if (entreComillas)
            {
                if (c == '"')
                {
                    if (i + 1 < linea.Length && linea[i + 1] == '"')
                    {
                        actual.Append('"');
                        i++;
                    }
                    else
                    {
                        entreComillas = false;
                    }
                }
                else
                {
                    actual.Append(c);
                }
            }
            else if (c == '"')
            {
                entreComillas = true;
            }
            else if (c == ';')
            {
                campos.Add(actual.ToString());
                actual.Clear();
            }
            else
            {
                actual.Append(c);
            }
        }
        campos.Add(actual.ToString());
        return campos;
    }
}
