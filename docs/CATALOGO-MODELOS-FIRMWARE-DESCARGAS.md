# Catálogo de modelos, firmware y descargas

> **Índice de selección.** Busca el código CECH completo de tu consola y cruza el firmware instalado. Este documento es un mapa de navegación, no una garantía de compatibilidad ni una orden de instalación.

**Descargas del proyecto**
- [Releases del repositorio](https://github.com/orbitalronin94/PS3-CARTUCHO-DORADO/releases)
- [Ejecuciones de compilación y artefactos ZIP](https://github.com/orbitalronin94/PS3-CARTUCHO-DORADO/actions/workflows/build-kit.yml)
- [Código fuente y documentación](https://github.com/orbitalronin94/PS3-CARTUCHO-DORADO)

Los enlaces a ZIP concretos se habilitarán en Releases cuando exista una publicación verificada. Mientras tanto, no se debe interpretar el enlace de Actions como un ZIP permanente: los artefactos de ejecución caducan según la retención configurada.

## Cómo usar este catálogo

1. Lee el código de la etiqueta inferior/trasera y anota el modelo completo (por ejemplo, CECHG04).
2. Comprueba que coincide con **Ajustes → Ajustes del sistema → Información del sistema**. Si no coincide, detente: puede haber una placa sustituida.
3. Anota el firmware instalado. No lo confundas con el firmware mínimo de fábrica (MinVerChk).
4. Localiza el modelo y la familia en la tabla.
5. Abre el ZIP/guía de la ruta indicada, y verifica de nuevo el modelo, la memoria flash y la compatibilidad del método para ese firmware exacto.
6. Si el modelo, sufijo, placa o firmware no aparecen, usa la fila **DESCONOCIDO** y no instales ningún PUP ni escribas la flash.

## Fichas individuales de modelo

- [PS3 FAT CECHG04 — NAND, rutas CFW A/B, alternativa HEN y avería Blu-ray](modelos/CECHG04.md)

Las fichas individuales prevalecen sobre las tablas resumidas cuando existan datos específicos de una revisión.

## Catálogo por familia y modelo

| Familia / códigos CECH habituales | Memoria habitual* | Orientación inicial | Firmware y guía/descarga |
|---|---|---|---|
| FAT CECHA / CECHB / CECHC / CECHE | NAND en las variantes documentadas | CFW tradicional; comprobar modelo y firmware | [Ruta A: 3.55 o inferior](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md) · [Ruta B: superior a 3.55](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md) |
| FAT CECHG (incluida CECHG04) | NAND | CFW tradicional; dump NAND obligatorio antes de parchear | [Ruta A](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md) · [Ruta B](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md) · [Guía NAND](NAND.md) |
| FAT CECHH / J / K / L / M / P / Q | NOR en variantes documentadas | CFW tradicional; verificar flash y firmware | [Ruta A](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md) · [Ruta B](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md) |
| Slim CECH-20xx | NOR | CFW tradicional generalmente compatible; confirmar firmware | [Ruta A](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md) · [Ruta B](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md) |
| Slim CECH-21xx | NOR | CFW tradicional generalmente compatible; confirmar firmware | [Ruta A](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md) · [Ruta B](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md) |
| Slim CECH-25xx | NOR | CFW condicional; comprobar MinVerChk y compatibilidad real | [Ruta B](../RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md) · [Ruta C/HEN](../RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md) |
| Slim CECH-30xx | NOR en variantes documentadas | HEN; no CFW tradicional | [Ruta C/HEN](../RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md) |
| Super Slim CECH-40xx / 42xx / 43xx | NOR o eMMC según variante | HEN; verificar sufijo y almacenamiento | [Ruta C/HEN](../RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md) |
| Modelo, sufijo o placa no identificados | DESCONOCIDA | No elegir ruta ni instalar | [Identificación y matriz técnica](MATRIZ-MODELOS-CECH.md) |

*La memoria indicada es orientativa y no sustituye la identificación de la placa. Existen revisiones, sufijos, placas sustituidas y variantes regionales. Nunca selecciones NAND/NOR/eMMC solo por la carcasa o por una tabla resumida.*

## Selector por firmware

El firmware por sí solo no determina CFW/HEN: primero debe ser un modelo compatible.

| Firmware instalado | Ruta orientativa en modelos CFW-compatibles | Guía y recursos |
|---|---|---|
| 3.55 o inferior | CFW directo (Ruta A) | [Ruta A](../RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md) |
| 3.56–4.91 | CFW con método de parcheo compatible (Ruta B) | [Subruta 3.56–4.91](../RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/3.56-4.91/README.md) |
| 4.92 | Verificar método y herramientas específicas de 4.92 | [Subruta 4.92](../RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/4.92/README.md) |
| 4.93 | Verificar método y herramientas específicas de 4.93; no reutilizar paquetes de 4.92 | [Subruta 4.93](../RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/4.93/README.md) |
| Otro / desconocido | No asumir compatibilidad | [Fuentes y matriz de modelos](MATRIZ-MODELOS-CECH.md) |

En modelos HEN, usa la [guía HEN](RUTA-HEN.md) y comprueba la versión exacta de HFW/firmware soportada por la herramienta vigente. No fuerces la Ruta B en una consola no compatible con CFW.

## Descargas de firmware y aplicaciones

Cartucho Dorado **no redistribuye PUP de Sony, HFW/CFW, dumps NAND, claves, juegos comerciales, DLC ni licencias RAP/RIF**. Cada guía de subruta debe enlazar a la fuente del desarrollador/proyecto y documentar el hash publicado para esa versión. Descarga únicamente desde la fuente enlazada por la guía correspondiente y vuelve a comprobar el hash antes de usarlo.

- [Inventario de binarios homebrew y sus fuentes](INVENTARIO-BINARIOS.md)
- [Homebrew: selección y advertencias](HOMEBREW.md)
- [PKGi y catálogos externos](PKGI.md)
- [Aviso de licencias y contenido de terceros](CONTENIDO-Y-LIMITACIONES.md)

Las aplicaciones de terceros pueden incorporar catálogos, listas o contenido servido por usuarios externos. El proyecto no opera ni controla esos servicios, no revisa cada elemento y no garantiza sus licencias, seguridad o procedencia. Comprueba cada fuente antes de descargar.

## Casos especiales

- [Lector Blu-ray averiado](../CASOS/LECTOR-BD-AVERIADO.md): no equivale automáticamente a NoBD.
- [Sin mando USB funcional](../CASOS/NO-HAY-MANDO-USB.md): resolver antes de Recovery o emparejamiento.
- [Con CFW o HEN ya instalado](../CASOS/CONSOLA-EN-CFW-O-HEN.md).
- [Recuperación y errores](../CASOS/RECUPERACION-Y-ERRORES.md).

## Mantenimiento del catálogo

Cada nueva combinación modelo/revisión/firmware debe añadirse con: código CECH completo, placa/flash confirmada, versión de firmware, ruta CFW/HEN validada, método y versión de herramienta, enlace de fuente primaria, hash y fecha de verificación. Si falta uno de esos datos, marcar **PENDIENTE DE VERIFICACIÓN** y no publicar una descarga como recomendada.

Fuentes de referencia:
- [PS3 Developer Wiki — SKU models](https://www.psdevwiki.com/ps3/SKU_Models)
- [PS3 Developer Wiki — Flash hardware](https://www.psdevwiki.com/ps3/Flash_%28Hardware%29)
- [ConsoleMods — Getting Started](https://consolemods.org/wiki/PS3:Getting_Started)
- [ConsoleMods — Firmwares](https://consolemods.org/wiki/PS3:Firmwares)
