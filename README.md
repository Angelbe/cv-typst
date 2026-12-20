# CV and cover letters

Repositorio Typst para mantener un CV y cartas de presentación en inglés y español. El contenido editorial se guarda en YAML; el diseño compartido está en `shared/`. Las plantillas usan una sola columna, texto seleccionable y tipografía sans-serif para facilitar la lectura por sistemas ATS.

## Estructura

- `cv/data/`: variantes públicas del CV en inglés y español.
- `cover-letter/data/`: cartas base en inglés y español.
- `cover-letter/custom/`: cartas personalizadas locales; no se versionan.
- `shared/profile.yaml`: fuente única de datos personales comunes y metadatos del perfil.
- `shared/`: tokens visuales y cabecera reutilizable.
- `dist/`: PDFs generados; no se versionan.

## Compilación

Requiere Typst instalado y tener un .env con los valores que se quiera poner con estas variables (opcionales).
`CV_EMAIL=ejemplo@gmail.com`
`CV_PHONE=+34 123 354 987`
`CV_PHOTO=ruta de la imágen`

```sh
./build.sh
./build.sh cover-letter/custom/company.yaml
```

Sin argumentos, el script compila ambos CVs y las dos cartas base. Con una ruta YAML, compila ambos CVs y solo esa carta.

Para compilar una variante concreta del CV:

```sh
typst compile --root . cv/main.typ dist/test-en.pdf --input variant=fullstack-en
typst compile --root . cv/main.typ dist/test-es.pdf --input variant=fullstack-es
```

La integración continua compila las dos variantes de CV en cada push a `main` y publica los PDFs como artifacts.
