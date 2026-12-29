# Ruta de liberación CFW — CECHG04

**Esta guía no autoriza a saltarse la comprobación del firmware.** La CECHG04 es una PS3 FAT con NAND y pertenece a los modelos compatibles con CFW, pero el procedimiento exacto depende de la versión y del estado de la consola.

## Paso 1 — identificar

- Confirma la etiqueta **CECHG04**.
- Anota el firmware desde Información del sistema.
- No actualices para “ponerte al día”.
- MinVerChk informa de la versión mínima de fábrica; no sustituye al número de firmware actual.

## Paso 2 — consultar el método vigente

Abre la guía ConsoleMods de instalación de CFW y la documentación oficial del PS3 Toolset enlazadas en [FUENTES.md](FUENTES.md). Comprueba que el firmware concreto está soportado por el método vigente. Los rangos de soporte pueden cambiar.

## Paso 3 — proteger NAND

Antes de parchear, crea un dump NAND completo y verifica su integridad con las herramientas documentadas. Conserva dos copias fuera de la consola. Si la verificación falla, NO continúes.

## Paso 4 — parchear e instalar

Sigue la guía vigente para **NAND**, no una guía para NOR. No mezcles versiones de herramientas ni PUP. Utiliza únicamente un CFW compatible con el modelo y el firmware, obtenido de la fuente oficial del desarrollador y con integridad comprobada.

Si el Toolset no admite tu firmware, detente. No intentes “forzarlo” con una página antigua. La alternativa con flasher hardware requiere equipo específico y experiencia técnica; no es una ruta para improvisar.

## Regla de parada

Si ves un error inesperado, una advertencia de flash, un tamaño de dump incorrecto o una instrucción que no coincide con CECHG04/NAND: cancela antes de escribir. No apagues durante una escritura de flash en curso.
