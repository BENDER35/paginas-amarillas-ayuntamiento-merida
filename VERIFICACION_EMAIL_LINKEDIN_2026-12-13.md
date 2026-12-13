# Verificación email + LinkedIn — paginas_amarillas_ayto_merida (v1.1.0, 2026-12-13)

Actualización masiva de la serie `paginas_amarillas_*`: búsqueda por correo y LinkedIn, verificación de correos e importación desde `sc_env_can (open)/enviados.json`.

- LinkedIn corporativo asignado: `(ninguno verificado)`
- Filas con LinkedIn tras la actualización: 0
- Correos con MX correcto en esta pasada: 60
- Correos importados desde enviados.json: 28

## Importados desde enviados.json

- `apnt@dip-badajoz.es`
- `arodilla@dip-badajoz.es`
- `cd.tic@juntaex.es`
- `ce.badajozurbana1@juntaex.es`
- `cformacion.cc.sexpe@juntaex.es`
- `ciudadania.oar@dip-badajoz.es`
- `col.ntrasradelcarmenvillaf@edu.juntaextremadura.net`
- `czambrano.informatica@dip-badajoz.es`
- `extremaduraempresa@juntaex.es`
- `fbarbero@dip-badajoz.es`
- `fblanco.informatica@dip-badajoz.es`
- `ggomez@dip-badajoz.es`
- `giraldez@unex.es`
- `info_alcaldes@dip-badajoz.es`
- `infomuni@dip-badajoz.es`
- `jlavila@dip-badajoz.es`
- `jsanchez.informatica@dip-badajoz.es`
- `mgalvan@dip-badajoz.es`
- `mgonzalez.informatica@dip-badajoz.es`
- `mparedes@dip-badajoz.es`
- `oac@dip-badajoz.es`
- `oia@dip-badajoz.es`
- `publicac@unex.es`
- `redes@dip-badajoz.es`
- `registrogral@dip-badajoz.es`
- `solicitudesfomento@dip-badajoz.es`
- `soporte@dip-badajoz.es`
- `templeo@dip-badajoz.es`

## Ficheros de datos

- CSV `datos/contactos.csv`: 128 filas, 0 con LinkedIn

## Idiomas de documentación

- es: `README.md`
- en: `README.en.md`
- eu: `README.eu.md`
- ast: `README.ast.md`

## Búsqueda por correo / LinkedIn

```bash
python3 buscar_contactos.py --email texto
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```


Nota: `email_verificacion` = `ok_mx` (sintaxis + MX), `sintaxis_ok_sin_mx`, `sintaxis_invalida` o `sin_correo_publicado`. La titularidad de los correos importados desde enviados.json se infiere del localpart/dominio y debe confirmarse en la fuente oficial. No se han añadido perfiles personales de LinkedIn sin verificación concluyente.
