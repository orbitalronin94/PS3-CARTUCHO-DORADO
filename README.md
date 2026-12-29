# 🟡 CARTUCHO DORADO — PS3 FAT CECHG04

**Una segunda vida para una PS3 comprada a finales de 2009 o en 2010, que apenas pudo disfrutarse durante su primer año por una avería en el lector.**

## Por qué existe este proyecto

Este repositorio nace de una historia muy concreta: una PS3 FAT CECHG04 que compré a finales de 2009 o en 2010 (no recuerdo con total precisión). Apenas estuvo un año en servicio antes de que el lector se estropeara, y desde entonces se quedó sin poder disfrutarse como consola. Ahora, tantos años después, la idea es intentar darle una segunda vida: liberarla de forma responsable, instalar homebrew, probar herramientas, aprender cómo funciona por dentro y convertirla en una pequeña máquina de cacharreo. Si conseguimos recuperarla, por fin tendrá una utilidad después de tantos años parada.

El nombre **Cartucho Dorado** representa precisamente eso: un kit preparado con cuidado, que permita recuperar el valor de la consola sin jugar a la ruleta rusa con su firmware.

No es una tienda de juegos piratas ni un instalador mágico. Es un proyecto comunitario y documentado para sacar partido a la PS3 con software libre, homebrew, demos y contenido distribuido legalmente.

## Repositorio multirruta: firmware + casuística

El proyecto no se limita a una sola avería ni a una sola familia de PS3. Se organiza por firmware y por estado de hardware/software. Cada ZIP de ruta incluye sus guías específicas, la documentación común y las casuísticas, de modo que pueda consultarse de forma independiente. Consulta la [matriz de casuísticas](docs/MATRIZ-DE-CASUISTICAS.md) y las [guías por avería/modelo](CASOS/README.md). Las rutas de firmware no sustituyen la comprobación del modelo, NAND/NOR, lector/controladora BD, Wi-Fi/Bluetooth y estado CFW/HEN.

## Tres rutas de liberación: elige solo después de comprobar modelo y firmware

La primera decisión es el firmware que muestra la consola en **Ajustes → Ajustes del sistema → Información del sistema**:

- **Ruta A — firmware 3.55 o inferior:** [abrir guía](RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md). En modelos FAT compatibles, la instalación de CFW puede hacerse directamente como actualización, siempre con un CFW correcto y verificado.
- **Ruta B — firmware superior a 3.55 en modelo CFW-compatible:** [abrir guía](RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md). Hace falta habilitar la instalación de CFW mediante un método de parcheo compatible con la versión concreta. Separa 3.56–4.91, 4.92 y 4.93; no mezcles sus herramientas.
- **Ruta C — modelo no compatible con CFW tradicional:** [abrir guía HEN](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md). Para modelos como Slim 30xx y Super Slim. CECH-25xx requiere comprobar su mínimo de fábrica antes de decidir.

La CECHG04 pertenece a la familia NAND. Nunca selecciones NOR. Antes de parchear, hay que crear y verificar un dump de la NAND.

## Empieza aquí

1. No actualices ni formatees la consola.
2. Lee [LEEME-PRIMERO](docs/LEEME-PRIMERO.md).
3. Anota el firmware exacto en [REGISTRO](docs/REGISTRO.md).
4. Escoge la ruta A, B o C después de cruzar modelo y firmware en la matriz de compatibilidad.
5. Lee [NAND](docs/NAND.md) antes de cualquier parcheo.
6. Detente si una instrucción no coincide con CECHG04/NAND.

## Qué prepara el kit

- Guías diferenciadas para CFW directo, CFW con parcheo y HEN.
- Preparación y verificación de NAND.
- Homebrew seleccionado y enlaces a sus fuentes originales.
- PKGi para gestionar catálogos legales de homebrew y contenido autorizado.
- Preparación del USB de 8 GB.
- Automatización para generar un ZIP reproducible y hashes SHA-256.

El empaquetador puede incluir PKG de Releases oficiales fijadas a versiones concretas. No incluye firmware CFW/PUP mientras no conozcamos la versión exacta de la consola.

## Qué no es

- No contiene juegos comerciales, DLC ni licencias de terceros.
- No ofrece catálogos de descargas no autorizadas.
- No contiene dumps NAND de otras consolas, claves ni credenciales.
- No garantiza que cualquier PKG funcione en cualquier CFW.

Ser dueño de un disco no convierte automáticamente en autorizada una descarga desde un tercero. Para conservar tus juegos físicos, el proyecto debe centrarse en métodos de respaldo propios y herramientas legítimas.

## Construcción y descarga

El ZIP completo se genera mediante GitHub Actions. Consulta [cómo construirlo](docs/README-ACTUALIZACIONES.md) y descarga el artefacto de la ejecución satisfactoria más reciente. Verifica siempre su SHA-256.

## Documentación

- [LEEME-PRIMERO](docs/LEEME-PRIMERO.md)
- [REGISTRO](docs/REGISTRO.md)
- [RUTA-CFW](docs/RUTA-CFW.md)
- [Ruta A: 3.55 o inferior](RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md)
- [Ruta B: superior a 3.55 en modelos CFW-compatible](RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md)
- [Ruta C: HEN para modelos sin CFW tradicional](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md)
- [NAND](docs/NAND.md)
- [Homebrew y riesgos de contenido externo](docs/HOMEBREW.md)
- [PKGi, catálogos legales y advertencia sobre contenido de terceros](docs/PKGI.md)
- [Inventario de binarios](docs/INVENTARIO-BINARIOS.md)
- [Preparar USB e instalar](docs/USB-SETUP.md)
- [Fuentes](docs/FUENTES.md)
- [Limitaciones](docs/CONTENIDO-Y-LIMITACIONES.md)
- [Matriz multirruta de casuísticas](docs/MATRIZ-DE-CASUISTICAS.md)
- [Archivos PUP de liberación por ruta](docs/LIBERACION-PUP.md)
- [Liberación Ruta A](RUTA_A_FIRMWARE_355_O_ANTERIOR/LIBERACION/README.md)
- [Liberación Ruta B](RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/README.md)
- [Casos de hardware y software](CASOS/README.md)
- [Lector Blu-ray averiado](CASOS/LECTOR-BD-AVERIADO.md)
- [Identificación de consola](CASOS/IDENTIFICACION-CONSOLA.md)
- [CFW, HEN y NoBD](CASOS/CFW-HEN-NOBD.md)

## Equipo objetivo

- Modelo: PS3 FAT CECHG04.
- Flash: NAND.
- USB: 8 GB, FAT32/MBR.
- Firmware actual: todavía desconocido.
- Modo de uso deseado: principalmente offline; conectar a Internet solo cuando una herramienta o descarga concreta lo requiera. No hace falta iniciar sesión en PSN.

**Principio del Cartucho Dorado:** primero entender, después respaldar, luego modificar. Nunca al revés.


## Compatibilidad por modelo y nuevos casos
- [Matriz de modelos CECH y CFW/HEN/NAND/NOR](docs/MATRIZ-MODELOS-CECH.md)
- [Sin mando USB funcional](CASOS/NO-HAY-MANDO-USB.md)
- [Con CFW o HEN ya instalado](CASOS/CONSOLA-EN-CFW-O-HEN.md)
- [Recuperación y errores](CASOS/RECUPERACION-Y-ERRORES.md)

La Ruta B ahora separa expresamente 4.92 de 4.93: Flash Writer 4.93 requiere HFW 4.93.1 y no debe reutilizarse en firmwares anteriores.
- [Ruta C — HEN para modelos sin CFW tradicional](RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md)
- [Guía maestra HEN](docs/RUTA-HEN.md)


## English documentation
- [English project overview](README.en.md)
- [Model matrix](docs/en/MODEL-MATRIX.md)
- [CFW routes](docs/en/CFW-ROUTES.md)
- [HEN route](docs/en/HEN-ROUTE.md)
- [Safety and recovery](docs/en/SAFETY.md)



## Preparación rápida
- [Ficha de arranque rápido](docs/FICHA-ARRANQUE-RAPIDO.md): modelo, firmware, mando, lector y selección de ruta en una sola hoja.

## Contribuir
Consulta [CONTRIBUTING.md](CONTRIBUTING.md) para añadir modelos, diagnósticos y rutas con fuentes verificables.

**Contenido del paquete:** el ZIP incluye documentación y PKG homebrew fijados a versiones concretas. Los PUP de CFW/HFW no se redistribuyen; cada subruta enlaza la descarga y el hash de referencia. No contiene juegos comerciales ni licencias.
