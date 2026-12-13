# Cómo contribuir

¡Gracias por querer mejorar JadeGlassPro! 💚

## Reportar un problema (fácil)

1. Ve a **Issues → New issue**.
2. Indica la aplicación (ej. Dolphin), tu distribución y escritorio (ej. Arch + niri).
3. Adjunta una **captura** del problema.

## Proponer un cambio

1. Haz **Fork** del repositorio y clónalo.
2. Edita los archivos dentro de `JadeGlassPro/`:
   - `JadeGlassPro.kvconfig` → colores, tamaños, márgenes.
   - `JadeGlassPro.svg` → la forma de los controles (se edita con Inkscape).
3. Prueba tus cambios:
   ```bash
   ./install.sh
   kvantumpreview
   ```
4. Sube los cambios y abre un **Pull Request** con una captura de antes/después.

## Reglas sencillas

- Mantén el estilo uniforme: borde 1 px, esquinas redondeadas y acento Jade `#72d8ae`.
- Un cambio por Pull Request.
- Al contribuir aceptas que tu aporte se publique bajo la licencia GPL-3.0.
