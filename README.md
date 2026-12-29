# 🟡 CARTUCHO DORADO — PS3 FAT CECHG04

**Kit de preparación, liberación CFW y homebrew para PlayStation 3 CECHG04 (NAND).**

> **Estado:** repositorio documental + empaquetador reproducible. El ZIP completo se construye con GitHub Actions y descarga tres PKG desde Releases oficiales fijadas a versiones concretas. No incluye CFW/PUP, exploits, dumps NAND ni bases de datos con enlaces a juegos comerciales.

## Empieza aquí — en este orden

1. **No actualices la PS3.** No formatees el disco ni restaures ajustes.
2. En la consola abre: **Ajustes → Ajustes del sistema → Información del sistema**.
3. Anota exactamente el número de **Software del sistema** en [REGISTRO.md](docs/REGISTRO.md).
4. Comprueba que la etiqueta indica **CECHG04**.
5. Lee [README A PRUEBA DE IDIOTAS](docs/LEEME-PRIMERO.md).
6. No empieces el parcheo de flash hasta tener un dump NAND completo y verificado.

## Qué incluye el ZIP generado

- PKGi PS3 v1.5.0.
- webMAN MOD 1.47.50 Installer.
- Apollo Save Tool v2.5.0.
- Documentación de CFW/NAND, instalación y recuperación.
- Manifiesto de binarios y hashes SHA-256.

Las versiones y enlaces están fijados en [Inventario de binarios](docs/INVENTARIO-BINARIOS.md). Los hashes se generan durante la compilación.

## Qué no incluye

- CFW/PUP: el firmware actual de tu consola es desconocido; no se puede escoger con seguridad.
- Dumps NAND/NOR, exploits ni datos únicos de la consola.
- Juegos comerciales, DLC o licencias de terceros.
- Catálogo PKGi preconfigurado con URLs no verificadas.

PKGi es un gestor/descargador: **no convierte cualquier catálogo de Internet en legal**. Configura únicamente fuentes con permiso de distribución.

## Descargar el paquete

1. Abre la pestaña **Actions**.
2. Ejecuta **Build Cartucho Dorado** con **Run workflow**.
3. Descarga el artefacto `CARTUCHO-DORADO-PS3`.
4. Comprueba el SHA-256 antes de copiarlo al USB.

Al crear un tag `vX.Y.Z`, GitHub Actions también publica una Release con el ZIP y su checksum. Consulta [cómo construirlo](docs/README-ACTUALIZACIONES.md).

## Documentos

- [LEEME-PRIMERO.md](docs/LEEME-PRIMERO.md)
- [REGISTRO.md](docs/REGISTRO.md)
- [RUTA-CFW.md](docs/RUTA-CFW.md)
- [NAND.md](docs/NAND.md)
- [HOMEBREW.md](docs/HOMEBREW.md)
- [PKGI.md](docs/PKGI.md)
- [INVENTARIO-BINARIOS.md](docs/INVENTARIO-BINARIOS.md)
- [FUENTES.md](docs/FUENTES.md)
- [CONTENIDO-Y-LIMITACIONES.md](docs/CONTENIDO-Y-LIMITACIONES.md)
- [USB-SETUP.md](docs/USB-SETUP.md) — preparar el USB e instalar los PKG.\n- [README-ACTUALIZACIONES.md](docs/README-ACTUALIZACIONES.md)

## Requisitos

- PS3 FAT CECHG04.
- USB de 8 GB; para herramientas de PS3 se suele usar FAT32/MBR.
- Un ordenador para descargar y comprobar el ZIP.
- Conexión a Internet durante las fases que requieran Toolset o descargas. No hace falta iniciar sesión en PSN.
- Alimentación estable; nunca interrumpas una operación de escritura de flash.

## Principio de seguridad

**Si el modelo, firmware, tipo de flash, archivo o instrucción no coincide exactamente, DETENTE.** No pruebes otro PUP, no uses un dump ajeno y no escribas NAND/NOR por intuición.
