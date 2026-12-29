# LEEME PRIMERO — guía a prueba de principiantes

## La historia de esta consola

Esta PS3 CECHG04 se compró a finales de 2009 o en 2010; la fecha exacta no está clara. El lector dejó de funcionar tras aproximadamente un año de servicio y desde entonces la consola no se ha podido disfrutar como se esperaba. El Cartucho Dorado nace para intentar recuperarla ahora: darle una segunda vida con CFW, homebrew y cacharreo, sin arriesgar la consola por ir deprisa.

## Preparar el USB

Descarga el repositorio, extrae el archivo de GitHub y copia la carpeta `USB/` al pendrive FAT32. La guía está en [USB/LEEME-USB.md](../USB/LEEME-USB.md). Las herramientas web PS3Xploit/PS3 Toolset necesitan Internet; no son PKG. Los instaladores homebrew oficiales se descargan y verifican con el script de `USB/04_APLICACIONES/`.

## Lo único que tienes que hacer ahora

1. Enciende la PS3 y espera a que aparezca el XMB.
2. Ve a **Ajustes**.
3. Entra en **Ajustes del sistema**.
4. Entra en **Información del sistema**.
5. Copia el número que aparece junto a **Software del sistema**.
6. Vuelve aquí y anótalo en [REGISTRO.md](REGISTRO.md).

**No pulses “Actualización del sistema”.** No conectes PSN. No instales ningún archivo todavía.

## Palabras que debes conocer

- **Firmware:** versión del software de sistema de la PS3.
- **CFW:** firmware personalizado que habilita funciones homebrew en modelos compatibles.
- **NAND:** memoria flash de la CECHG04. No es lo mismo que NOR.
- **Dump:** copia de lectura de la memoria flash.
- **Verificar:** comprobar que el dump es íntegro y corresponde a tu consola.
- **PKG:** paquete instalable de PS3.
- **Homebrew:** software creado por la comunidad, no necesariamente oficial de Sony.
- **PKGi:** aplicación que muestra una lista de paquetes y puede descargarlos. Las fuentes que configures determinan qué contenido ofrece.

## Prohibido hasta nuevo aviso

- No actualizar el firmware.
- No formatear el HDD.
- No parchear la flash.
- No instalar un CFW al azar.
- No usar archivos NAND/NOR de otra PS3.
- No descargar PKG desde páginas espejo desconocidas.
- No instalar RAP/RIF ajenos.

## Cuándo puedes seguir

Solo después de conocer el firmware exacto y revisar la ruta correspondiente en [RUTA-CFW.md](RUTA-CFW.md). Antes de cualquier parcheo, lee [NAND.md](NAND.md).
