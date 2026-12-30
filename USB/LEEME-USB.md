# CARTUCHO DORADO — USB CECHG04

## Contenido seleccionado
- Flash Writer 4.93: archivos fijados a un commit upstream.
- HFW 4.93.1 y Evilnat 4.93 CEX estándar: descargados por Actions y verificados con MD5 y SHA-256.
- Diagnóstico NAND: PyPS3Checker standalone (herramienta para PC, no app PS3).
- Homebrew: PKGi PS3, webMAN MOD, Apollo Save Tool, ManaGunZ Mod build 639, IRISMAN 4.91.2 y RetroArch PSX CE beta04.
- Movian eliminado. PS3HEN eliminado porque esta ruta es CFW para CECHG04.

## Preparar el pendrive
1. FAT32 y tabla MBR.
2. Extrae el ZIP del artefacto.
3. Copia el contenido de PS3_CARTUCHO_DORADO a la raíz del USB, no la carpeta contenedora.
4. Conserva rutas y nombres. No mezcles HFW y CFW en PS3/UPDATE/PS3UPDAT.PUP.

## Compatibilidad y cautelas
- CECHG04 usa NAND, nunca NOR.
- No escribir flash sin dump completo de esta consola, dos copias verificadas y análisis satisfactorio.
- ManaGunZ Mod build 639 declara pruebas en Evilnat 4.93 CFW; confirma las notas upstream.
- IRISMAN 4.91.2 declara soporte 4.91, no se certifica aquí para 4.93: opcional, no instalar hasta confirmar compatibilidad.
- RetroArch PSX CE beta04 es antiguo (2022), opcional; revisar compatibilidad.
- PKGi es un cliente, no una tienda oficial. Solo utilizar catálogos y contenido autorizado. No se incluyen juegos comerciales, DLC ni licencias.
- SHA256SUMS.local.txt registra hashes de integridad; si upstream no publica hash, no equivale a firma del desarrollador.

## Orden
Confirma modelo, firmware actual y ruta. Instala HFW solo cuando la guía actual lo indique. Dump y verificación NAND antes de parchear. Instala CFW solo después de confirmar el parcheo. Homebrew, después del primer arranque correcto del CFW.
