# Herramientas adicionales descargables desde proyectos upstream

Esta carpeta contiene utilidades de diagnóstico y homebrew opcional. Descárgalas con `sh descargar-recursos.sh` desde Termux (Android) o Linux. Requiere `curl`, `unzip`, `sha256sum` y `md5sum`.

## Archivos que prepara el script

| Archivo | Origen | Uso / límite |
|---|---|---|
| `PS3HEN_offline.zip` | PS3Xploit/PS3HEN, commit fijado | Instalador web local de HEN; requiere HFW compatible y seguir la guía |
| `PyPS3checker-standalone.zip` | littlebalup/PyPS3tools, commit fijado | Checker standalone para Windows; el código Python del proyecto puede ejecutarse en otros entornos con dependencias |
| `IRISMAN_4.91.pkg` | Release oficial aldostools/IRISMAN 4.91 | Opcional; la Release declara soporte 4.91, no se certifica aquí para 4.93 |
| `ManaGunZ_v1.41.pkg` | Release oficial Zarh/ManaGunZ 1.41 | Opcional y antiguo (2022); revisar compatibilidad antes de instalar |
| `MinVerChk.zip` | aldostools/flashwriter | Herramienta de diagnóstico para firmware mínimo; no informa del firmware actual |
| `FLASH_WRITER_493/index.html` + `flash493.P3T` | aldostools/flashwriter, commit fijado | Flash Writer 4.93 para autoalojamiento local; solo para 4.93.1 HFW y consolas CFW-compatibles |

## Verificación

El script fija commits/tags, comprueba los tamaños publicados por GitHub y calcula SHA-256 local de todos los archivos descargados. ManaGunZ además se contrasta con el MD5 que el autor publicó en la Release.

**Importante:** cuando upstream no publica SHA-256, el hash generado localmente es una referencia de integridad para futuras copias; no equivale a una firma del autor ni prueba por sí solo la autenticidad del binario.

## Límites

- PS3HEN no es una ruta CFW; solo debe usarse con el modelo y HFW soportados.
- Flash Writer 4.93 modifica la flash. En CECHG04 selecciona NAND, nunca NOR. No ejecutes el escritor sin dump completo y verificado, alimentación estable y plan de recuperación.
- PS3 Toolset clásico cubre 4.75–4.92; para 4.93 se utiliza un método distinto. No mezcles sus archivos.
- IRISMAN 4.91 y ManaGunZ 1.41 se mantienen como opcionales por antigüedad/alcance de compatibilidad.
- No se incluyen PUP de firmware, juegos, DLC, RAP/RIF, claves ni dumps de consolas.
