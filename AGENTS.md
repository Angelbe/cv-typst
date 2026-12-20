# Guía del repositorio

1. **Privacidad estricta:** Este repositorio es público. Nunca escribas correos electrónicos personales, teléfonos ni cartas dirigidas a empresas reales en archivos versionados. Inyecta siempre los datos de contacto vía `sys.inputs`; guarda cartas personalizadas en `cover-letter/custom/`, ignorado por Git.
2. **Separación entre datos y diseño:** Todo el contenido editorial vive en YAML (`cv/data/` y `cover-letter/data/`). Los estilos globales viven exclusivamente en `shared/tokens.typ`. No acoples estilos puntuales dentro de los datos ni uses saltos de línea manuales para maquetar.
3. **Reglas ATS:** Mantén el contenido del CV estrictamente a una columna, con texto 100 % vectorial y seleccionable, sin iconos para datos clave y con tipografía sans-serif estándar. Se admite foto de perfil opcional. El CV no debe superar dos páginas A4 ni dejar una página final con solo 2–3 líneas huérfanas.
4. **Foto y contacto:** El CV admite foto opcional y los datos de contacto (`email`, `phone`, `photo`) se inyectan mediante `sys.inputs`. Nunca hardcodees email ni teléfono en los YAML públicos.
5. **Fuentes de verdad:** Mantén los estilos en `shared/tokens.typ`, la cabecera en `shared/header.typ` y el contenido editorial en YAML (`cv/data/` y `cover-letter/data/`).
6. **Perfil común:** Los datos personales comunes y metadatos del perfil viven exclusivamente en `shared/profile.yaml`; no los dupliques en los YAML de `cv/data/` ni `cover-letter/data/`.
7. **Convenciones:** Usa nombres de archivo `kebab-case` o `camelCase`, sin espacios ni tildes. Las importaciones compartidas siempre usan rutas absolutas desde la raíz (`/shared/...`).
8. **Verificación obligatoria:** Tras cualquier cambio, compila desde la raíz con `typst compile --root . cv/main.typ dist/test-en.pdf --input variant=fullstack-en` y, según corresponda, con `fullstack-es` o `cover-letter/main.typ`. Confirma que compila sin errores ni páginas en blanco.
9. **Estilo de redacción:** Evita los guiones largos (`—`) en textos narrativos, como cartas de presentación y resúmenes. Prefiere comas, puntos o dos puntos para mantener un tono natural y humano.
