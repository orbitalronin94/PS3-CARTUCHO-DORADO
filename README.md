# 🟡 CARTUCHO DORADO — Kit multirruta para PlayStation 3

**Kit comunitario para diagnosticar, recuperar y liberar PS3 FAT, Slim y Super Slim, con aplicaciones homebrew y advertencias de seguridad/licencia.**

## Descargar para preparar el USB

La carpeta preparada para copiar al pendrive está en **[USB/](USB/LEEME-USB.md)**. Para obtenerla completa desde GitHub, usa **Code → Download ZIP**, extrae el repositorio y copia el contenido de `USB/` a la raíz del USB FAT32. Ese ZIP es solo el formato de descarga automática de GitHub: **Cartucho Dorado no exige crear ni descargar un ZIP personalizado**.

La carpeta incluye el selector de liberación, enlaces a las herramientas web/exploits, instaladores homebrew disponibles y sus hashes/instrucciones. Algunas herramientas de explotación son servicios web y necesitan conexión a Internet; no son PKG que puedan instalarse desde el USB.

## Origen del proyecto

Este repositorio nace de una PS3 FAT CECHG04 comprada a finales de 2009 o durante 2010 (fecha exacta por confirmar), que apenas pudo disfrutarse durante su primer año por una avería en el lector Blu-ray. La idea es darle una segunda vida y documentar el proceso para otras PS3.

## Selector de rutas

1. **Ruta A — CFW directo (firmware actual 3.55 o inferior):** solo para modelos CFW-compatibles. [Guía](RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md).
2. **Ruta B — CFW con parcheo:** para modelos CFW-compatibles con firmware superior. El método cambia según la versión; incluye PS3 Toolset y la herramienta web actual para 4.93. [Guía](RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md).
3. **Ruta C — HEN:** para modelos que no admiten CFW tradicional. [Guía](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md).

Consulta [la matriz de modelos CECH](docs/MATRIZ-MODELOS-CECH.md), [la matriz de casuísticas](docs/MATRIZ-DE-CASUISTICAS.md) y [LEEME-PRIMERO](docs/LEEME-PRIMERO.md).

## Reglas de seguridad

- No actualices ni formatees antes de identificar la ruta.
- No mezcles procedimientos NAND, NOR y eMMC.
- No escribas la flash sin un dump completo, verificado y específico de esa consola.
- No uses PUP, dumps, claves ni archivos de otra PS3.
- No uses NoBD solo porque el lector no lea discos: primero diagnostica lector, mecanismo y controladora Blu-ray.
- No des por válida una guía antigua sin comprobar que sigue vigente para ese firmware.

## Aplicaciones y contenido de terceros

Las aplicaciones homebrew son proyectos de terceros y conservan sus propias licencias. Algunas pueden leer catálogos, listas, plugins o archivos aportados por usuarios/servidores externos. Cartucho Dorado no opera, audita ni controla esos servicios ni puede garantizar la licencia, seguridad, integridad o procedencia de cada archivo externo. La propiedad de un disco físico no autoriza automáticamente cualquier descarga desde terceros.

No se incluyen juegos comerciales, DLC, licencias RAP/RIF, claves, dumps de otras consolas ni firmware Sony/CFW/HFW. Los firmware se obtienen solo desde fuentes verificadas y se seleccionan según el modelo y la versión exactos.

## Documentación principal

- [Carpeta USB y guía de copia](USB/LEEME-USB.md)
- [Selector de exploit web / PS3Xploit](USB/01_LIBERACION/EXPLOITS-WEB.md)
- [Catálogo por modelo, firmware y descargas](docs/CATALOGO-MODELOS-FIRMWARE-DESCARGAS.md)
- [Ficha CECHG04](docs/modelos/CECHG04.md)
- [Matriz de modelos y flash](docs/MATRIZ-MODELOS-CECH.md)
- [NAND y copias de seguridad](docs/NAND.md)
- [Homebrew y contenido externo](docs/HOMEBREW.md)
- [PKGi y catálogos](docs/PKGI.md)
- [Inventario de binarios](docs/INVENTARIO-BINARIOS.md)
- [Contribuir](CONTRIBUTING.md)
- [English overview](README.en.md)

**Principio del Cartucho Dorado:** primero identificar, después respaldar, luego modificar. Nunca al revés.
