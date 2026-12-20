# Guía del repositorio

1. **Privacidad estricta:** Este repositorio es público. Nunca escribas correos electrónicos personales, teléfonos ni cartas dirigidas a empresas reales en archivos versionados. Inyecta siempre los datos de contacto vía `sys.inputs`; guarda cartas personalizadas en `cover-letter/custom/`, ignorado por Git.
2. **Separación entre datos y diseño:** Todo el contenido editorial vive en YAML (`cv/data/` y `cover-letter/data/`). Los estilos globales viven exclusivamente en `shared/tokens.typ`. No acoples estilos puntuales dentro de los datos ni uses saltos de línea manuales para maquetar.
3. **Reglas ATS:** Mantén un diseño estrictamente de una columna, sin iconos para datos clave, texturas de fondo ni tipografías no estándar. El CV debe caber en una página A4.
4. **Convenciones:** Usa nombres de archivo `kebab-case` o `camelCase`, sin espacios ni tildes. Las importaciones compartidas siempre usan rutas absolutas desde la raíz (`/shared/...`).
5. **Verificación obligatoria:** Tras cualquier cambio, compila desde la raíz con `typst compile --root . cv/main.typ dist/test-en.pdf --input variant=fullstack-en` y, según corresponda, con `fullstack-es` o `cover-letter/main.typ`. Confirma que compila sin errores ni páginas en blanco.
