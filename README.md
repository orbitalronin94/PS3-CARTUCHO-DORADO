# 🟡 CARTUCHO DORADO — PS3 FAT CECHG04

**Kit de preparación, liberación CFW y homebrew para PlayStation 3 CECHG04 (NAND).**

> **Estado de esta primera versión:** documentación y estructura publicadas. Todavía NO incluye instaladores PKG/PUP, exploits, dumps NAND ni catálogos de descargas. No instales nada basándote en un nombre de archivo sin verificar su origen y compatibilidad.

## Empieza aquí — en este orden

1. **No actualices la PS3.** No formatees el disco ni restaures ajustes.
2. En la consola abre: **Ajustes → Ajustes del sistema → Información del sistema**.
3. Anota exactamente el número de **Software del sistema** en [REGISTRO.md](docs/REGISTRO.md).
4. Comprueba que la etiqueta inferior/trasera indica **CECHG04**.
5. Lee [README A PRUEBA DE IDIOTAS](docs/LEEME-PRIMERO.md).
6. No empieces el parcheo de flash hasta tener un dump NAND completo y verificado.

## ¿Qué prepara este repositorio?

- Identificación de firmware y árbol de decisión para CFW.
- Protección y verificación de NAND (este modelo pertenece a la familia NAND).
- Instalación ordenada de homebrew.
- PKGi PS3 para catálogos legales de homebrew, demos, freeware y contenido autorizado.
- Fuentes oficiales, licencias y solución de problemas.

## Lo que NO es

No es un instalador automático ni un firmware personalizado. No contiene juegos comerciales, claves, licencias RAP/RIF, dumps de consola ni enlaces a copias no autorizadas. PKGi es un gestor/descargador: **no convierte cualquier catálogo de Internet en legal**.

## Descarga

En GitHub pulsa **Code → Download ZIP** para descargar el repositorio. También puedes abrir **Releases** cuando se publique una versión empaquetada. El ZIP de GitHub contiene los archivos de este repositorio, no binarios externos que no estén expresamente incluidos.

## Documentos

- [LEEME-PRIMERO.md](docs/LEEME-PRIMERO.md) — guía para principiantes.
- [REGISTRO.md](docs/REGISTRO.md) — apunta el firmware y el estado de la consola.
- [RUTA-CFW.md](docs/RUTA-CFW.md) — árbol de decisión, sin improvisaciones.
- [NAND.md](docs/NAND.md) — copia de seguridad y verificación.
- [HOMEBREW.md](docs/HOMEBREW.md) — utilidades recomendadas.
- [PKGI.md](docs/PKGI.md) — configuración de catálogos legales.
- [FUENTES.md](docs/FUENTES.md) — repositorios y documentación originales.
- [CONTENIDO-Y-LIMITACIONES.md](docs/CONTENIDO-Y-LIMITACIONES.md) — manifiesto exacto.

## Requisitos

- PS3 FAT CECHG04.
- USB de 8 GB; para las herramientas de PS3 se suele usar FAT32/MBR.
- Un ordenador para descargar y comprobar archivos.
- Conexión a Internet durante las fases que requieran Toolset o descargas. No hace falta iniciar sesión en PSN.
- Alimentación estable; nunca interrumpas una operación de escritura de flash.

## Principio de seguridad

**Si el modelo, firmware, tipo de flash, archivo o instrucción no coincide exactamente, DETENTE.** No pruebes otro PUP, no uses un dump ajeno y no escribas NAND/NOR por intuición.
