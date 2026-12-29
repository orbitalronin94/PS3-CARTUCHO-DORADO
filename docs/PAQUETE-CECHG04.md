# Preparar el USB — caso CECHG04

El objetivo operativo es descargar el repositorio, extraerlo y copiar la carpeta `USB/` al pendrive FAT32. No hace falta un ZIP personalizado del proyecto. GitHub ofrece el repositorio como archivo comprimido estándar; al extraerlo se obtiene la estructura de carpetas.

La carpeta USB contiene:
- Selector de ruta CFW/HEN y enlaces de herramientas web.
- Guía PS3Xploit/PS3 Toolset/ps3tool.com, con rangos de firmware diferenciados.
- Instaladores homebrew descargados desde Releases oficiales cuando están disponibles en la compilación.
- Inventario, hashes y avisos de licencia/procedencia.
- Guías de respaldo NAND, Recovery y diagnóstico del lector.

## Caso CECHG04

CECHG04 es una FAT CFW-compatible con NAND. No instales nada hasta conocer el firmware actual. MinVerChk no sustituye al firmware instalado. Haz un dump NAND completo y verifícalo antes de parchear. No elijas NOR.

## Rutas cubiertas

- Ruta A: firmware actual 3.55 o inferior.
- Ruta B: 3.56–4.74, transición específica; 4.75–4.92 PS3 Toolset; 4.93 ps3tool.com o Flash Writer 4.93 con sus requisitos.
- Ruta C: HEN como alternativa o para modelos sin CFW tradicional.

## Límites de distribución

No se incluyen PUP de Sony/CFW/HFW, dumps NAND, claves, juegos comerciales, DLC ni licencias RAP/RIF. Las herramientas web necesitan conexión a Internet. Las aplicaciones y catálogos de terceros conservan sus propias licencias; Cartucho Dorado no certifica el contenido que servicios externos ofrezcan.

La compilación de Actions puede seguir generando un artefacto de verificación, pero no es el método principal de distribución ni sustituye la carpeta versionada del repositorio.
