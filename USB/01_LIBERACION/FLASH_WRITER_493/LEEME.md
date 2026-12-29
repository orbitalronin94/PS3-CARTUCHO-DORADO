# PS3Xploit Flash Writer 4.93 — copia local

Este directorio se completa ejecutando `USB/05_HERRAMIENTAS_ADICIONALES/descargar-recursos.sh`. Descarga el HTML y `flash493.P3T` desde el repositorio oficial aldostools/flashwriter, commit fijado.

## Para qué sirve

Flash Writer 4.93 es una herramienta no oficial de escritura/parcheo de flash. Su publicación requiere **HFW 4.93.1**. No es el PS3 Toolset clásico y no sirve como archivo universal para todos los firmwares.

Fuentes:
- Código y archivos: https://github.com/aldostools/flashwriter/tree/main/493
- Release/discusión técnica: https://www.psx-place.com/threads/ps3xploit-flash-writer-4-93-hfw-req.49967/
- Guía de instalación: https://consolemods.org/wiki/PS3:Installing_CFW

## Autoalojar desde Android

1. Descarga los recursos con el script anterior.
2. Instala Python 3 en Termux si no está instalado.
3. Conecta PS3 y móvil a la misma red local (por ejemplo, el hotspot del móvil).
4. En Termux, entra en esta carpeta `FLASH_WRITER_493`.
5. Ejecuta `python -m http.server 8000 --bind 0.0.0.0`.
6. Averigua la IP local del móvil en esa red y abre desde el navegador PS3 `http://IP_DEL_MOVIL:8000/`.

El servidor simple sirve los archivos estáticos del directorio. No expongas el servidor a Internet ni uses copias modificadas de terceros.

## Advertencia crítica para CECHG04

CECHG04 es NAND. Si el método exacto y el firmware coinciden, selecciona NAND, no NOR. Haz un dump completo y verifícalo antes de cualquier parcheo. La guía actual advierte que en consolas NAND con firmware 4.93, tras aplicar el parche, puede entrar en Safe Mode tras cada reinicio hasta reinstalar el firmware. Ten listo el PUP correcto y un mando USB funcional antes de empezar. No apagues ni interrumpas una escritura.

No ejecutes esta herramienta si no conoces el firmware actual, si no has verificado el dump, o si no tienes un plan de recuperación. Si no puedes cumplir esos requisitos, detente y usa una ruta de diagnóstico.
