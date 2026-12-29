# Archivos de liberación (PUP): política del kit

Cada ruta de firmware debe contener una carpeta `LIBERACION/` con su manifiesto de PUP y herramientas. No basta con un enlace genérico.

## Perfiles actuales documentados
- Ruta A (firmware actual 3.55 o inferior): CFW retail compatible directamente; sin HFW intermedio.
- Ruta B (firmware actual superior a 3.55): HFW/intermedio si el firmware lo requiere, herramienta de parcheo exacta y después CFW retail compatible.
- Casos NoBD/NoBT: se habilitan solo después de confirmar avería de la placa lógica BD o Bluetooth, no por síntomas ambiguos.

## Perfil de referencia para retail CEX CFW-compatible
La documentación consultada recomienda Evilnat 4.93 Cobra 8.5; para retail se referencia la variante CEX. HFW 4.93.1 se usa como paso intermedio en la ruta de parcheo cuando proceda. Los modelos DEX y las consolas no compatibles con CFW requieren otra ruta y no deben recibir este PUP.

## Descarga y verificación
- Índice de firmwares y variantes: https://consolemods.org/wiki/PS3:Firmwares
- Instalación CFW y métodos de parcheo: https://consolemods.org/wiki/PS3:Installing_CFW
- Guía de 4.93 Flash Writer y CFW: https://store.brewology.com/ps3/guides/cfw/

No redistribuimos un PUP cuya procedencia/hash no pueda verificarse. La presencia de un manifiesto no significa que el archivo binario esté incluido en el ZIP. No se construye un ZIP final hasta que el activo se haya descargado, validado y probado contra el modelo/flash objetivo.

## Prohibiciones de seguridad
Nunca usar PUP de otra consola, DEX en retail CEX, NOR en NAND, NoBD/NoBT sin diagnóstico o firmware descargado de mirrors desconocidos. No ejecutar actualización por Internet desde XMB para instalar CFW: puede instalar OFW.


## Estado de los binarios en el ZIP
Los directorios `LIBERACION/` contienen el manifiesto, la variante que corresponde y la fuente de descarga. **Los PUP de Sony/HFW/CFW no se redistribuyen dentro del ZIP**: son archivos de firmware de terceros, dependen del modelo y del procedimiento exacto, y no deben mezclarse en un paquete universal. Descárgalos desde la fuente del desarrollador enlazada en la subruta y verifica el hash publicado antes de usarlos.
