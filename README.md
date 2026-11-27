# paintBrushJSP

An ActionScript 3 / Adobe Flash drawing application for interactive kiosks and touch screens. It provides freehand painting with several brushes, erasers, colors, stencils, mural backgrounds, a virtual keyboard, keyboard shortcuts, and actions to save, print or email the resulting image. The project also includes the Flash source (`.fla`), compiled `.swf`, a Windows wrapper configuration, and supporting libraries/utilities.

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

For security reasons, some parts of this project may have been edited or removed. In particular, credentials and personal addresses found in configuration and helper scripts have been replaced with redaction placeholders; email-related features require you to supply your own settings before they can work.

## Requirements / How to run

- Adobe Flash Professional / Adobe Animate with ActionScript 3 support (the `.fla` is a modern Flash authoring file).
- ActionScript 3 libraries included in the repository: `as3corelib.swc`, `greensock.swc`, `coreAS3Definitions.swc`, `NorthcodeAS3Lib.swc`.
- Adobe Flash Player or a compiled projector for running the `.swf`.
- Windows for the provided `PaintBrush.exe` wrapper; the email feature uses the bundled `blat.exe` helper and `config.xml`.
- To run: open `PaintBrush.fla` in Flash/Animate and publish the movie, or run `PaintBrush.exe` on Windows. To rebuild the executable wrapper, use `PaintBrush.spf` with the corresponding SWF Studio/Northcode tooling. SMTP helper archives under `docs/smtp/` are reference utilities only.

## Disclaimer

This software is provided without any warranty of any kind. No liability is accepted for errors, data loss, or damages resulting from its use.

**AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

## Notes

A nested copy of an older PaintBrush variant (`old_estable/`) is excluded from publication. Third-party libraries and reference tools under the project root and `docs/` are retained.

---

# paintBrushJSP

Aplicación de dibujo en ActionScript 3 / Adobe Flash pensada para quioscos interactivos y pantallas táctiles. Ofrece pintura libre con varios pinceles, gomas, colores, plantillas, fondos murales, teclado virtual, atajos de teclado y acciones para guardar, imprimir o enviar por correo la imagen resultante. El proyecto incluye además la fuente Flash (`.fla`), el `.swf` compilado, la configuración del envoltorio para Windows y bibliotecas/utilidades de apoyo.

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas. En concreto, las credenciales y direcciones personales encontradas en la configuración y en guiones auxiliares se han sustituido por marcadores de anonimización; las funciones de correo requieren que proporciones tu propia configuración para funcionar.

## Requisitos / Cómo ejecutar

- Adobe Flash Professional / Adobe Animate con soporte para ActionScript 3 (el `.fla` es un archivo de autoría Flash moderno).
- Bibliotecas ActionScript 3 incluidas en el repositorio: `as3corelib.swc`, `greensock.swc`, `coreAS3Definitions.swc`, `NorthcodeAS3Lib.swc`.
- Adobe Flash Player o un proyector compilado para ejecutar el `.swf`.
- Windows para el envoltorio `PaintBrush.exe` proporcionado; la función de correo usa el auxiliar `blat.exe` incluido y `config.xml`.
- Para ejecutar: abre `PaintBrush.fla` en Flash/Animate y publica la película, o ejecuta `PaintBrush.exe` en Windows. Para reconstruir el envoltorio ejecutable, usa `PaintBrush.spf` con las herramientas SWF Studio/Northcode correspondientes. Los archivos SMTP de `docs/smtp/` son utilidades de referencia.

## Aviso

El software se proporciona sin ningún tipo de garantía. No se asume responsabilidad por errores, pérdida de datos o daños que puedan producirse como consecuencia de su uso.

**Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

## Notas

Se excluye de la publicación una copia anidada de una variante anterior de PaintBrush (`old_estable/`). Se conservan las bibliotecas de terceros y las herramientas de referencia ubicadas en la raíz del proyecto y en `docs/`.
