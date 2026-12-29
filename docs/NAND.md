# NAND — copia y verificación antes de modificar

La CECHG04 pertenece a la familia de PS3 FAT con memoria NAND. Confirma el modelo y usa una guía que indique expresamente NAND.

## Antes de leer

- USB preparado según la guía de la herramienta.
- Alimentación estable.
- Espacio suficiente y dos destinos de copia.
- Herramienta obtenida de su repositorio oficial.
- Instrucciones actualizadas para la versión exacta de firmware.

## Después del dump

1. Conserva el archivo original sin editar.
2. Copia el dump a una segunda ubicación.
3. Calcula y guarda SHA-256 de ambas copias.
4. Comprueba que ambas copias coinciden.
5. Ejecuta el verificador recomendado por la documentación de PyPS3tools.
6. Guarda el informe de verificación.

**No parchees si hay errores o dudas.** No uses dumps descargados de Internet ni de otra consola. El dump puede contener datos únicos de tu máquina: no lo publiques ni lo compartas.

Herramientas y guías: [FUENTES.md](FUENTES.md).
