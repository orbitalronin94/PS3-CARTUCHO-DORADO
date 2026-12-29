# Cómo se construye y actualiza el ZIP

Este repositorio genera el paquete completo mediante GitHub Actions.

## Construcción automática

Cada push a `main` y cada tag `v*` ejecutan el workflow **Build Cartucho Dorado**. Al terminar:
1. Abre la pestaña **Actions**.
2. Entra en la ejecución más reciente de **Build Cartucho Dorado**.
3. Descarga el artefacto `CARTUCHO-DORADO-PS3`.
4. Verifica el archivo `.sha256` antes de usarlo.

También puedes ejecutar manualmente el workflow con **Run workflow**.

## Release etiquetada

Al publicar un tag `vX.Y.Z`, el workflow construye el mismo ZIP y adjunta el archivo y su SHA-256 a una GitHub Release.

## Versiones fijadas

El empaquetador usa tags concretos de los proyectos originales para que dos compilaciones no cambien silenciosamente a una versión distinta. Para actualizar una aplicación:
1. Comprueba la Release upstream.
2. Revisa cambios y compatibilidad.
3. Actualiza la URL, versión y tamaño esperado en `scripts/build-kit.sh`.
4. Actualiza `docs/INVENTARIO-BINARIOS.md`.
5. Haz push y revisa el artefacto de Actions.

## Límite importante

La automatización no puede escoger un CFW seguro sin conocer el firmware exacto de la consola. El PUP se mantiene fuera del ZIP común hasta identificar firmware y confirmar método.
