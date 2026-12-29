# 🟡 CARTUCHO DORADO — Kit multirruta para PlayStation 3

**Un proyecto comunitario para diagnosticar, recuperar, liberar de forma responsable y aprovechar distintas PS3 FAT, Slim y Super Slim.**

## Origen del proyecto

Este repositorio nace de una historia concreta: una PS3 FAT CECHG04 comprada a finales de 2009 o en 2010 (fecha exacta por confirmar), que apenas pudo disfrutarse durante su primer año por una avería en el lector Blu-ray. La idea inicial era darle una segunda vida y aprender a cacharrear con ella. El objetivo ha crecido: convertir lo aprendido en un kit reutilizable por otras personas y modelos de PS3.

## Objetivo universal

Cartucho Dorado no es un instalador universal ni presupone que todas las PS3 sean iguales. Debe identificar y separar las rutas según:

- Familia y modelo completo (FAT, Slim, Super Slim y revisión/sufijo).
- Placa y tipo de memoria flash (NAND, NOR o eMMC).
- Firmware instalado y, cuando corresponda, firmware mínimo de fábrica.
- Compatibilidad real con CFW, HEN y herramientas disponibles en ese momento.
- Estado de hardware: lector y controladora Blu-ray, Wi-Fi/Bluetooth, almacenamiento, mandos y posibles modificaciones previas.

La CECHG04 NAND es el primer caso de prueba, no el único modelo admitido. Las matrices son orientativas: ante una revisión desconocida, placa sustituida o discrepancia entre etiqueta y sistema, se detiene el procedimiento hasta identificar el hardware.

## Selector de rutas

1. **Ruta A — CFW directo (3.55 o inferior):** solo para modelos que admitan CFW y con firmware/modelo confirmados. [Guía](RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md).
2. **Ruta B — CFW mediante parcheo:** para modelos CFW-compatibles con firmware superior a 3.55. Las herramientas dependen del firmware exacto y de la compatibilidad vigente. [Guía](RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md).
3. **Ruta C — HEN:** para modelos que no admiten CFW tradicional. Algunos modelos, como ciertas CECH-25xx, requieren comprobaciones adicionales; no se asigna HEN/CFW por prefijo sin verificar. [Guía](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md).

Consulta primero la [matriz de modelos CECH](docs/MATRIZ-MODELOS-CECH.md), la [matriz de casuísticas](docs/MATRIZ-DE-CASUISTICAS.md) y [LEEME-PRIMERO](docs/LEEME-PRIMERO.md).

## Reglas de seguridad

- No actualices ni formatees antes de identificar la ruta.
- No mezcles procedimientos NAND, NOR y eMMC.
- No escribas la flash sin un dump completo, verificado y específico de esa consola.
- No uses PUP, dumps, claves ni archivos de otra PS3.
- No uses NoBD solo porque el lector no lea discos: primero diagnostica lector, mecanismo y controladora emparejada.
- No instales nada si el mando, Recovery o los requisitos de red del método no están resueltos.
- No des por válida una guía antigua sin comprobar que sigue vigente para ese firmware.

## Paquetes modulares

El sistema de compilación debe producir ZIP independientes: kit completo, rutas A/B/C, subrutas por rango de firmware, documentación, conjunto de homebrew y un ZIP por aplicación. Cada paquete incluirá las advertencias necesarias para entenderlo fuera del ZIP completo. El índice y los hashes SHA-256 se publican junto a los paquetes.

Los PUP de firmware no se redistribuyen en el kit: se enlazan a fuentes oficiales o reconocidas y se verifica su hash según la subruta. No se incluyen juegos comerciales, DLC ni licencias RAP/RIF.

## Aplicaciones y contenido de terceros

Las aplicaciones homebrew son proyectos de terceros y conservan sus propias licencias. Algunas pueden leer catálogos, listas, plugins o archivos aportados por usuarios/servidores externos. Cartucho Dorado no opera, audita ni controla esos servicios ni puede garantizar la licencia, seguridad, integridad o procedencia de cada archivo externo. Consulta siempre la licencia y la fuente del contenido. La propiedad de un disco físico no autoriza automáticamente cualquier descarga desde terceros.

## Documentación principal

- [Catálogo por modelo, firmware y enlaces de descarga](docs/CATALOGO-MODELOS-FIRMWARE-DESCARGAS.md)
- [Ficha completa CECHG04 — primer modelo documentado](docs/modelos/CECHG04.md)
- [Paquete único completo para CECHG04](docs/PAQUETE-CECHG04.md)
- [Ficha de identificación rápida](docs/FICHA-ARRANQUE-RAPIDO.md)
- [Matriz de modelos CECH y memoria flash](docs/MATRIZ-MODELOS-CECH.md)
- [Matriz de casuísticas](docs/MATRIZ-DE-CASUISTICAS.md)
- [Ruta A: CFW directo](RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md)
- [Ruta B: CFW con parcheo](RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md)
- [Ruta C: HEN](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md)
- [NAND y copias de seguridad](docs/NAND.md)
- [Homebrew y contenido externo](docs/HOMEBREW.md)
- [PKGi y catálogos](docs/PKGI.md)
- [Inventario de binarios](docs/INVENTARIO-BINARIOS.md)
- [Paquetes modulares](docs/PAQUETES-MODULARES.md)
- [Contribuir con nuevos modelos/casos](CONTRIBUTING.md)
- [English overview](README.en.md)

**Principio del Cartucho Dorado:** primero identificar, después respaldar, luego modificar. Nunca al revés.
