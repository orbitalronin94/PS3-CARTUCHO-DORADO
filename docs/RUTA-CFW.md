# Ruta de liberación CFW — CECHG04

**Esta guía no autoriza a saltarse la comprobación del firmware.** La CECHG04 es una PS3 FAT con NAND y pertenece a los modelos compatibles con CFW, pero el procedimiento exacto depende de la versión y del estado de la consola.

## Paso 1 — identificar

- Confirma la etiqueta **CECHG04**.
- Anota el firmware actual desde Ajustes → Ajustes del sistema → Información del sistema.
- No actualices para “ponerte al día”.
- MinVerChk informa de la versión mínima de fábrica; no sustituye al número de firmware actual.

## Paso 2 — elegir método según firmware (referencia consultada 29-12-2026)

- **3.55 o inferior:** la guía ConsoleMods indica que se puede instalar CFW compatible directamente como una actualización normal, tras confirmar el modelo y el archivo.
- **3.56 a 4.74:** no improvises. Consulta el método de transición a una versión compatible con las herramientas de parcheo actuales; no instales OFW/HFW por intuición.
- **4.75 a 4.92:** PS3 Toolset (bguerville) declara soporte en ese rango. Verifica que el servicio esté operativo antes de empezar.
- **4.93:** PS3 Toolset clásico no soporta 4.93. ConsoleMods documenta ps3tool.com como herramienta web alternativa basada en ingeniería inversa del Toolset, con funciones aún no equivalentes. En consolas NAND con 4.93, la guía advierte que después de parchear la flash la consola puede arrancar siempre en Safe Mode hasta reinstalar el firmware. No avances sin haber leído la guía actualizada y tener preparado el procedimiento de recuperación.
- **Fuera de los rangos documentados:** detente y espera a que se actualicen las herramientas o consulta una ruta de flasher hardware con un técnico experimentado.

## Paso 3 — proteger NAND

Antes de parchear, crea un dump NAND completo y verifica su integridad con PyPS3Checker. Conserva dos copias fuera de la consola. Si la verificación falla, NO continúes. CECHG usa NAND: nunca selecciones NOR.

## Paso 4 — parchear e instalar

Sigue la guía vigente para **NAND**, no una guía para NOR. No mezcles versiones de herramientas ni PUP. Utiliza únicamente un CFW compatible con el modelo y el firmware, obtenido de la fuente oficial del desarrollador y con integridad comprobada.

Si la herramienta no admite tu firmware, detente. No intentes “forzarla” con una página antigua. La alternativa con flasher hardware requiere equipo específico y experiencia técnica; no es una ruta para improvisar.

## Regla de parada

Si ves un error inesperado, una advertencia de flash, un tamaño de dump incorrecto o una instrucción que no coincide con CECHG04/NAND: cancela antes de escribir. No apagues durante una escritura de flash en curso.

## Fuentes de referencia

- ConsoleMods, guía CFW: https://consolemods.org/wiki/PS3:Installing_CFW
- ConsoleMods, PS3 Toolset: https://consolemods.org/wiki/PS3:PS3_Toolset
- PS3 Toolset clásico (4.75–4.92): https://www.ps3toolset.com/
- Herramienta web alternativa ps3tool.com (4.80–4.93): https://ps3tool.com/
- PS3Xploit NAND dumper (4.10–4.93; solo lectura/dump): https://ps3.projects.regdev.me/flashdumper/index_nand.html
