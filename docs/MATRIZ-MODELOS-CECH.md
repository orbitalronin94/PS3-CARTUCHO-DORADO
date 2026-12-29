# Matriz de modelos PS3 — CFW, HEN y tipo de flash

**Documento de orientación, no sustituto de la comprobación por modelo exacto.** Revisión: 29-12-2026. Si una herramienta detecta incompatibilidad, manda la comprobación de la herramienta y se cancela.

## Clasificación inicial

| Familia comercial | Modelos | Ruta general | Qué falta confirmar |
|---|---|---|---|
| FAT | CECHA–CECHQ | CFW tradicional compatible en los modelos retail FAT | Modelo completo, flash NAND/NOR, firmware y estado de la placa |
| Slim | CECH-20xx | CFW compatible | Firmware actual y mínimo de fábrica |
| Slim | CECH-21xx | CFW compatible | Firmware actual y mínimo de fábrica |
| Slim | CECH-25xx | CFW condicional | MinVerChk / mínimo de fábrica; no asumir por el prefijo |
| Slim | CECH-30xx | HEN, no CFW tradicional | Firmware/HFW exactos |
| Super Slim | CECH-40xx / 42xx / 43xx | HEN, no CFW tradicional por software | Revisión exacta y tipo de almacenamiento; algunas variantes tienen eMMC |

## NAND y NOR: no deducir a ojo

- **NAND:** FAT CECHA/B/C/E/G.
- **NOR:** FAT CECHH/J/K/L/M/P/Q; Slim CECH-20xx/21xx/25xx/30xx; Super Slim con sufijos B/C en las familias documentadas.
- **eMMC:** algunas Super Slim CECH-4xxxA. No confundas eMMC con NOR.
- Los sufijos y revisiones importan. Para modelos no listados, unidades de desarrollo o placas sustituidas, consulta el diagrama técnico antes de seleccionar una herramienta.
- La selección final debe hacerse con la tabla de modelo y con la detección de la herramienta de dump/flash. No selecciones un tipo de memoria solo por el aspecto de la carcasa.
- CECHG04 del caso original: NAND.

## Regla de compatibilidad CFW

La compatibilidad no se decide por firmware actual únicamente. En modelos Slim condicionales se debe comprobar el mínimo de fábrica (MinVerChk) y/o el resultado de una herramienta de compatibilidad actual. El firmware mínimo no es el firmware instalado actualmente.

## Fuentes
- PS3 Developer Wiki — Flash hardware: https://www.psdevwiki.com/ps3/Flash_%28Hardware%29
- PS3 Developer Wiki — SKU models: https://www.psdevwiki.com/ps3/SKU_Models
- ConsoleMods — Getting Started: https://consolemods.org/wiki/PS3:Getting_Started
- PSX-Place — Flash Writer 4.93: https://www.psx-place.com/resources/ps3xploit-flash-writer-4-93-hfw-req.1691/
- ConsoleMods — Firmwares: https://consolemods.org/wiki/PS3:Firmwares

Si el modelo no aparece, es una consola de desarrollo, tiene placa sustituida o la etiqueta no coincide con la información del sistema, clasifícala como **DESCONOCIDA** y no instales ningún PUP.
