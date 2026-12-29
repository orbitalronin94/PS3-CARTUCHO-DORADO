# Ficha de modelo — PlayStation 3 FAT CECHG04

> **Caso fundador de Cartucho Dorado.** Esta ficha está centrada en CECHG04. No se debe aplicar a otro CECH por semejanza visual.

## Identificación y hardware

| Campo | Resultado para CECHG04 |
|---|---|
| Familia | PlayStation 3 FAT |
| Modelo | CECHG04 |
| Región | G = región europea |
| Memoria flash | **NAND** (no NOR) |
| Compatibilidad CFW | Sí, modelo CFW-compatible |
| Ruta principal | CFW (Ruta A o B según firmware instalado) |
| Ruta alternativa | HEN, solo si se elige expresamente en vez de CFW |
| Lector Blu-ray | En esta consola hay una avería conocida del lector; falta determinar si es lente/mecanismo o placa lógica/controladora |

La identificación CECHG04 debe coincidir con la etiqueta y con el hardware real. Si la placa se sustituyó, la etiqueta no basta. Antes de cualquier modificación, confirmar el modelo y que la memoria detectada es NAND.

## Datos que aún faltan de esta consola

- Firmware instalado actualmente: **pendiente**.
- Firmware mínimo de fábrica (MinVerChk): **pendiente de comprobar**; no es lo mismo que el firmware instalado.
- Estado de la placa lógica Blu-ray/emparejamiento: **pendiente de diagnóstico**.
- Estado de Wi-Fi/Bluetooth: **pendiente**.
- Dump NAND completo y validado: **pendiente**.
- Mando USB funcional para Recovery/Safe Mode: **pendiente**.

**No se elige una ruta de instalación hasta conocer el firmware actual.** No actualices la consola para “ponerla al día” antes de identificar su estado.

## Selector de rutas para CECHG04

### Ruta A — firmware instalado 3.55 o inferior

<badge color="success">CFW directo</badge>

CECHG04 admite CFW. Si el firmware instalado es 3.55 o inferior, la guía de instalación contempla instalar CFW CEX compatible directamente desde USB, sin usar el exploit web de la Ruta B.

- Guía del proyecto: [Ruta A](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md).
- Procedimiento de referencia: [ConsoleMods — Installing CFW](https://consolemods.org/wiki/PS3:Installing_CFW).
- Firmware y variantes: [ConsoleMods — Firmwares](https://consolemods.org/wiki/PS3:Firmwares).

Antes de instalar: verificar que el PUP corresponde a CEX, a la versión escogida y a una consola NAND; revisar el estado de la NAND y conservar un dump íntegro. No usar un PUP DEX, D-PEX ni archivos de otra consola.

### Ruta B1 — firmware instalado entre 3.56 y 4.74

<badge color="warning">Requiere comprobar método intermedio</badge>

No hay un único procedimiento seguro para todo este rango. La documentación de instalación de CFW indica que, en firmwares anteriores al rango soportado por el exploit web moderno, puede ser necesario actualizar a una versión intermedia compatible. La versión y el orden exactos deben salir de la guía vigente, no de una actualización improvisada.

- Guía del proyecto: [Ruta B — 3.56 a 4.91](../RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/3.56-4.91/README.md).
- Referencia: [ConsoleMods — Installing CFW](https://consolemods.org/wiki/PS3:Installing_CFW).
- Tabla de firmware: [ConsoleMods — Firmwares](https://consolemods.org/wiki/PS3:Firmwares).

**No instalar directamente HFW 4.93.1 como paso automático** desde este rango. Primero hay que confirmar el método de transición admitido para la versión exacta.

### Ruta B2 — firmware instalado 4.75 a 4.92

<badge>CFW mediante parcheo de flash</badge>

Para consolas CFW-compatibles, ConsoleMods documenta PS3 Toolset para 4.75–4.92 OFW/HFW. La disponibilidad del servicio y el soporte de la versión exacta deben comprobarse el mismo día del procedimiento.

- Guía del proyecto: [Ruta B](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md).
- Subruta 4.92: [Guía 4.92](../RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/4.92/README.md).
- Referencia: [ConsoleMods — Installing CFW](https://consolemods.org/wiki/PS3:Installing_CFW).
- Herramienta: [PS3 Toolset](https://www.ps3toolset.com/).

CECHG04 es NAND: seleccionar NAND cuando el método lo solicite. Antes de parchear, obtener un dump completo, conservar el original y verificarlo con PyPS3Checker. No continuar si aparecen errores.

### Ruta B3 — firmware instalado 4.93

<badge color="warning">Método 4.93 específico</badge>

Hay dos referencias documentadas para el entorno 4.93. No son intercambiables con herramientas antiguas:

1. **ps3tool.com**, herramienta web basada en la ingeniería inversa de PS3 Toolset, documentada para 4.80–4.93 OFW/HFW. ConsoleMods advierte que no todas las funciones del Toolset original están implementadas.
2. **PS3Xploit Flash Writer 4.93**, que requiere HFW 4.93.1. La publicación del desarrollador describe comprobaciones de firmware mínimo/actual, compatibilidad CFW, hashes de parches y dump de flash. CECHG04 debe identificarse como NAND.

- Guía principal: [ConsoleMods — Installing CFW](https://consolemods.org/wiki/PS3:Installing_CFW).
- ps3tool.com: [Abrir herramienta](https://ps3tool.com/).
- Flash Writer 4.93: [Publicación del desarrollador en PSX-Place](https://www.psx-place.com/threads/ps3xploit-flash-writer-4-93-hfw-req.49967/).
- HFW 4.93.1: [PUP desde PS3Xploit](https://www.ps3xploit.me/firmware/hfw/HFW_4.93.1_PS3UPDAT.PUP). MD5 publicado: `D5B1F953972D0FBBBA5981181D5DD086`.
- CFW Evilnat 4.93: [Publicación y variantes CEX/NoBD/NoBT](https://www.psx-place.com/threads/4-93-evilnat-w-cobra-v8-5-cex-pex-d-pex.39743/).

**Particularidad NAND en 4.93:** la guía actual de ConsoleMods advierte que, después de aplicar el parche en consolas NAND, puede entrar en Safe Mode tras cada reinicio hasta reinstalar el firmware. No es una señal para improvisar: hay que preparar previamente el mando USB, el PUP correcto y el procedimiento completo de recuperación. No apagar a la fuerza ni cambiar de método a mitad del proceso.

### Ruta C — PS3HEN en CECHG04 (alternativa, no ruta recomendada)

PS3HEN admite todas las familias PS3, incluida una CECHG04, pero esta consola sí es CFW-compatible. Por tanto, HEN se documenta como alternativa deliberada, no como paso previo ni como complemento que haya que instalar antes del CFW.

- [Guía HEN del proyecto](../RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md).
- [Repositorio oficial PS3HEN](https://github.com/PS3Xploit/PS3HEN).
- [Portal PS3Xploit](https://www.ps3xploit.me/).
- [Compatibilidad de PS3HEN 3.6.0](https://github.com/PS3Xploit/PS3HEN/blob/master/README.md).

No instales HFW/HEN si la intención es conservar una ruta CFW ya preparada. La guía de firmwares advierte que instalar OFW/HFW sobre una consola con CFW o después de parchear la flash puede obligar a repetir el exploit.

## Diagnóstico del lector Blu-ray: no elegir NoBD por intuición

La avería conocida de esta PS3 se describe como “el lector dejó de funcionar”, pero eso no demuestra que la controladora Blu-ray esté dañada.

- **Lente/mecanismo defectuoso:** puede impedir leer discos sin que la placa lógica esté averiada. No justifica por sí solo un CFW NoBD.
- **Placa lógica/controladora averiada, ausente o no emparejada:** puede requerir una solución específica y, si el CFW elegido lo contempla, una variante NoBD.
- **Estado sin diagnosticar:** mantener CFW estándar como referencia y no seleccionar NoBD todavía.

NoBD y NoBT son variantes específicas, no “mejoras”. No usar NoBD para saltarse un diagnóstico.

## NAND: respaldo obligatorio antes de escribir

1. Confirmar físicamente/por herramienta que la flash es NAND.
2. Usar una memoria USB FAT32 con tabla MBR y el puerto indicado por la guía de la herramienta.
3. Obtener el dump completo con la herramienta compatible con el firmware.
4. Guardar dos copias sin editar, en ubicaciones distintas.
5. Calcular SHA-256 de ambas y comprobar que coinciden.
6. Ejecutar PyPS3Checker y conservar el informe.
7. No parchear si el dump es incompleto, no coincide o presenta errores.

- [Guía NAND del proyecto](NAND.md).
- [PyPS3tools](https://github.com/littlebalup/PyPS3tools).
- [Guía de instalación CFW y advertencias NAND](https://consolemods.org/wiki/PS3:Installing_CFW).

El dump puede contener datos únicos de la consola. No subirlo al repositorio, no compartirlo y no sustituirlo por un dump descargado.

## Descargas y archivos que NO se deben empaquetar

- No incluir PUP de Sony, HFW/CFW ni exploits de terceros en el ZIP genérico sin revisar licencias y condiciones de redistribución; enlazar a la fuente original y publicar hashes.
- No incluir dumps NAND de ejemplo, claves, act.dat, RAP/RIF, juegos comerciales ni DLC.
- Los PKG homebrew se incluyen solo si la licencia y la procedencia permiten redistribución; si no, se ofrece enlace a la Release oficial.
- No incluir bases de datos de tiendas/catálogos de terceros sin auditar su procedencia y contenido.

## Fuentes de referencia

- [ConsoleMods — Installing CFW](https://consolemods.org/wiki/PS3:Installing_CFW)
- [ConsoleMods — Firmwares](https://consolemods.org/wiki/PS3:Firmwares)
- [PS3Xploit Flash Writer 4.93 — desarrollador](https://www.psx-place.com/threads/ps3xploit-flash-writer-4-93-hfw-req.49967/)
- [HFW 4.93.1 — publicación](https://www.psx-place.com/threads/hfw-4-93-1-hybrid-firmware-official-release.49792/)
- [PS3HEN — repositorio oficial](https://github.com/PS3Xploit/PS3HEN)

---
**Estado de esta ficha:** preparada como documentación de rutas; la ruta exacta de esta consola sigue pendiente hasta leer el firmware instalado y comprobar el estado de la placa Blu-ray.
