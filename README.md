# MurciaGram · El Pinterest de la Región de Murcia

Galería visual de inspiración con tarjetas de ocho municipios y parajes de la Región de Murcia. Práctica obligatoria de CSS3.

🔗 **Demo:** https://TU-USUARIO.github.io/murciagram/ _(sustituir tras el despliegue)_

## Qué incluye
- HTML5 semántico: `header`, `nav`, `main`, `aside`, `footer` (sin `div` genéricos).
- SEO: `viewport`, `robots index/follow`, `description` y Open Graph.
- CSS mobile-first con sintaxis de rangos (`width >= 600px`, `width <= 800px`, `width > 800px`), sin `min-width` ni `max-width`.
  - Móvil: 1 columna (Flexbox).
  - Tableta: 2 columnas (Flexbox con wrap).
  - Escritorio: CSS Grid (cabecera, `aside` fijo de 260px, galería Flexbox y pie).
- `@media print`: oculta el aside y los botones, fondo blanco y texto legible.
- Tarjetas con `border-radius`, `box-shadow`, hover/foco con `transform: scale()` y curvas `cubic-bezier`.
- Botón "Guardar" con efecto permanente mediante `:checked` y `:has()`.
- Overlay estilo Pinterest: oscurece la foto y muestra texto, icono de "Me gusta" y enlace a la web oficial.
- Imágenes con `<picture>` (móvil `width <= 600px` / escritorio) y `loading="lazy"`.

## Preparado para la fase JS
Cada tarjeta tiene `data-municipio`, un checkbox `.like-toggle` y la variable `--order` (`order: var(--order)`), de modo que el JS solo tendrá que cambiar `--order` para subir la tarjeta al primer puesto.

## Fotos y automatización
1. Descarga 8 fotos (Unsplash/Pixabay) y guárdalas en `assets/raw` como `murcia.jpg`, `lorca.jpg`, `cartagena.jpg`, `caravaca.jpg`, `aguilas.jpg`, `mula.jpg`, `cieza.jpg`, `calblanque.jpg`.
2. Instala [ImageMagick](https://imagemagick.org).
3. En VS Code: `Ctrl+Shift+B` (tarea **Optimizar imágenes (ImageMagick)**, definida en `.vscode/tasks.json`).
4. Se generan en `assets/img` las variantes `*-mobile.jpg` (400 px) y `*-desktop.jpg` (1000 px).

Comando manual equivalente:
```bash
magick lorca.jpg -resize 400x lorca-mobile.jpg
```

## Créditos
Fotografías: _(indicar autor y fuente de cada foto)_.
