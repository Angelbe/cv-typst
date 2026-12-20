# CV and cover letters

Repositorio Typst para mantener un CV y cartas de presentación en inglés y español. El contenido editorial se guarda en YAML; el diseño compartido está en `shared/`. Las plantillas usan una sola columna, texto seleccionable y tipografía sans-serif para facilitar la lectura por sistemas ATS.

## Estructura

- `cv/data/`: variantes públicas del CV en inglés y español.
- `cover-letter/data/`: carta base genérica.
- `cover-letter/custom/`: cartas personalizadas locales; no se versionan.
- `shared/`: tokens visuales y cabecera reutilizable.
- `dist/`: PDFs generados; no se versionan.

## Compilación

Requiere Typst instalado. Copia `.env.example` a `.env` y añade los datos de contacto privados si quieres incluirlos. La foto es opcional; establece `CV_PHOTO` a la ruta de una imagen accesible desde la raíz Typst. También se pueden inyectar estos valores directamente con `--input`.

```sh
./build.sh
./build.sh cover-letter/custom/company.yaml
```

Para compilar una variante concreta del CV:

```sh
typst compile --root . cv/main.typ dist/test-en.pdf --input variant=fullstack-en
typst compile --root . cv/main.typ dist/test-es.pdf --input variant=fullstack-es
```

La integración continua compila las dos variantes de CV en cada push a `main` y publica los PDFs como artifacts. Las variables `CV_EMAIL`, `CV_PHONE` y `CV_PHOTO` son opcionales.
