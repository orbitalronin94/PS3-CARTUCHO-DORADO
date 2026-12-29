# Cartucho Dorado — carpeta USB

Esta carpeta está pensada para copiarse a la raíz de un USB FAT32. No requiere instalar nada en un ordenador ni ejecutar un instalador automático en la PS3.

## Preparar el pendrive

1. Descarga el repositorio desde GitHub: **Code → Download ZIP**.
2. Extrae el archivo en el móvil/ordenador.
3. Copia el contenido de esta carpeta `USB/` a la raíz del pendrive.
4. Mantén la estructura de subcarpetas.
5. Conecta el USB a la PS3 solo cuando la guía de tu firmware lo indique.

GitHub entrega las carpetas mediante su archivo ZIP estándar. No hay un ZIP personalizado del Cartucho Dorado como formato obligatorio. Si GitHub habilita descarga de directorios en el futuro, se podrá usar; hoy la forma fiable de obtener la carpeta completa es descargar el repositorio y extraerlo.

## Qué contiene

- `01_LIBERACION/`: selector y enlaces a exploits/herramientas web.
- `02_COPIAS_Y_DIAGNOSTICO/`: instrucciones para NAND, comprobación y recuperación.
- `03_FIRMWARE/`: guía para obtener el PUP correcto desde fuente fiable; no incluye PUP.
- `04_APLICACIONES/`: script para descargar PKG homebrew oficiales y sus hashes, más enlaces a aplicaciones opcionales.

## Caso CECHG04

La CECHG04 es FAT con NAND y admite CFW tradicional. No selecciones NOR. Antes de parchear, conoce el firmware instalado y prepara un dump NAND completo y verificado. La avería del lector Blu-ray no demuestra por sí sola que necesites NoBD.

## Importante

Los exploits web necesitan conexión a Internet y se abren desde el navegador de la PS3; no se instalan como PKG. El script de aplicaciones se ejecuta en Linux/Termux con conexión a Internet, no dentro de la PS3. Los PKG también pueden descargarse manualmente desde sus enlaces oficiales.

No se incluyen juegos comerciales, DLC, licencias RAP/RIF, credenciales, dumps de otras consolas, claves, PUP de Sony ni CFW/HFW. Los catálogos externos pueden contener enlaces de terceros que Cartucho Dorado no controla ni certifica.
