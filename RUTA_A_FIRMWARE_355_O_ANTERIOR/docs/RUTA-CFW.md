# Ruta de liberación CFW — CECHG04

**Esta guía no autoriza a saltarse la comprobación del firmware.** La CECHG04 es una PS3 FAT con NAND y pertenece a los modelos compatibles con CFW, pero el procedimiento exacto depende de la versión y del estado de la consola.

## Paso 1 — identificar

- Confirma la etiqueta **CECHG04**.
- Anota el firmware actual desde Ajustes → Ajustes del sistema → Información del sistema.
- No actualices para “ponerte al día”.
- MinVerChk informa de la versión mínima de fábrica; no sustituye al número de firmware actual.

## Paso 2 — elegir método según firmware (revisión 29-12-2026)

- **3.55 o inferior:** si el modelo es CFW-compatible, se puede instalar CFW retail compatible directamente como actualización local, siguiendo la guía vigente.
- **3.56–4.91:** usa únicamente el método de parcheo compatible con esa versión exacta. La disponibilidad de PS3 Toolset/PS3Xploit ha cambiado; comprueba el rango vigente antes de abrir la herramienta.
- **4.92:** la referencia es PS3 Toolset/bgtoolset cuando esté operativo y cubra esa versión. No uses el Flash Writer específico de 4.93.
- **4.93:** la ruta documentada por Evilnat requiere HFW 4.93.1 y Flash Writer 4.93. El Flash Writer 4.93 no se debe reutilizar en firmwares anteriores. Revisa las notas específicas de NAND, porque el comportamiento de Safe Mode tras el parcheo puede requerir reinstalar firmware.
- **Superior a 4.93 o sin herramienta confirmada:** detenerse.

Para una consola retail CEX, selecciona el CFW CEX compatible. No elijas PEX, D-PEX, DEX, NoBD o NoBT sin una razón técnica documentada.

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
- Herramienta web alternativa ps3tool.com (4.80–4.93): https://www.psx-place.com/resources/ps3xploit-flash-writer-4-93-hfw-req.1691/
- PS3Xploit NAND dumper (4.10–4.93; solo lectura/dump): https://ps3.projects.regdev.me/flashdumper/index_nand.html
