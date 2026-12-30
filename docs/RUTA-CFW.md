# Ruta de liberación CFW — CECHG04

La CECHG04 es una PS3 FAT con NAND y compatible con CFW tradicional. El procedimiento exacto depende del firmware actual y del estado de la consola. **No empieces por el exploit web si el firmware actual es 3.55 o inferior.**

## 1. Identificar

- Confirma la etiqueta CECHG04 y que la placa no haya sido sustituida.
- Anota el firmware actual desde Ajustes → Ajustes del sistema → Información del sistema.
- MinVerChk indica el mínimo de fábrica; no sustituye al firmware actual.
- No actualices para “ponerte al día”.

## 2. Elegir herramienta según firmware actual

- **3.55 o inferior:** CFW CEX compatible directamente, si el modelo/estado lo permiten. No hace falta el exploit web de Ruta B.
- **3.56–4.74:** requiere transición a firmware compatible. Caso documentado de este proyecto: CECHG04 OFW 4.46 → HFW 4.93.1 → PS3Xploit Flash Writer 4.93 (NAND) → dump verificado → parcheo → Evilnat 4.93 CEX NoBD elegido por el usuario. Procedimiento detallado en [la guía USB específica](../USB/01_LIBERACION/RUTA_CECHG04_OFW446_A_CFW493_NOBD.md).
- **4.75–4.92:** PS3 Toolset clásico (bguerville), siempre que el servicio admita la versión concreta.
- **4.93:** ps3tool.com es la herramienta web alternativa basada en ingeniería inversa de PS3 Toolset y documentada para 4.80–4.93. Como método distinto, PS3Xploit Flash Writer 4.93 requiere HFW 4.93.1. No mezcles los dos métodos ni uses archivos de otra versión.
- **Superior a 4.93 o sin herramienta confirmada:** detenerse.

Fuentes y pasos actualizados: [selector PS3Xploit y herramientas web](../USB/01_LIBERACION/EXPLOITS-WEB.md), [ConsoleMods — Installing CFW](https://consolemods.org/wiki/PS3:Installing_CFW).

## 3. Proteger NAND

Antes de parchear, crea un dump NAND completo y verifica su integridad con PyPS3Checker. Conserva dos copias fuera de la consola. Si la verificación falla, NO continúes. CECHG04 usa NAND: nunca selecciones NOR.

## 4. Parchear e instalar

Sigue la guía vigente específica para NAND. No mezcles versiones de herramientas ni PUP. Utiliza únicamente CFW CEX compatible con modelo y firmware, obtenido de la fuente original del desarrollador y con integridad comprobada.

**Aviso específico 4.93/NAND:** la guía actual de ConsoleMods advierte que después del parcheo algunas consolas NAND pueden entrar en Safe Mode tras cada reinicio hasta reinstalar el firmware. Antes de empezar, prepara mando USB funcional, PUP correcto y recuperación. No improvises ni apagues durante una escritura.

## 5. Avería del lector

NoBD solo si se confirma una avería de controladora/placa lógica Blu-ray o una condición que requiera esa variante. Una lente que no lee discos no basta. Diagnostica lente, mecanismo, conexión y controladora antes de elegir NoBD.

## Regla de parada

Si aparece un error, un tamaño de dump incorrecto o una instrucción que no coincide con CECHG04/NAND, cancela antes de escribir.
