# RUTA B — Firmware superior a 3.55

Esta ruta se aplica solo después de comprobar que el modelo es compatible con CFW tradicional. En Slim 25xx hay que comprobar el mínimo de fábrica; CECH-30xx y Super Slim deben ir por la ruta HEN, no por esta.

## Subrutas por firmware actual

- **3.56–4.74:** no actualices por intuición. Comprueba el método de transición y la versión intermedia que ConsoleMods documenta para ese firmware exacto.
- **4.75–4.92:** ConsoleMods documenta PS3 Toolset para este rango; confirma que el servicio está operativo y que admite tu versión exacta. No mezcles parches de otra versión.
- **4.93:** ConsoleMods documenta ps3tool.com (basado en ingeniería inversa de PS3 Toolset) para 4.80–4.93 OFW/HFW. Como alternativa separada, PS3Xploit Flash Writer 4.93 requiere HFW 4.93.1. No confundas ambos métodos ni instales HFW por rutina.
- **Superior a 4.93 o firmware sin herramienta confirmada:** detenerse.

## Para todas las subrutas
1. Confirma el modelo CECH completo y CFW-compatibilidad.
2. Confirma firmware actual, no el mínimo de fábrica.
3. Identifica NAND/NOR con una fuente fiable.
4. Prepara USB FAT32/MBR, mando USB funcional y alimentación estable.
5. Crea dump completo y verifica su integridad antes de cualquier parcheo.
6. Usa únicamente la herramienta compatible con el firmware exacto.
7. Instala CFW retail compatible después del parcheo.

## Particularidad CECHG04
CECHG04 es FAT NAND. Nunca selecciones NOR. En el procedimiento 4.93 NAND puede haber un reinicio a Safe Mode después del parcheo; prepara mando USB y el procedimiento de recuperación antes de empezar.

## NoBD / NoBT
NoBD solo si se confirma problema de placa lógica Blu-ray o ausencia/desconexión que requiera esa variante. Una lente que no lee discos no basta. NoBT solo si Bluetooth está averiado. No selecciones ambas variantes sin diagnóstico.

## Fuentes
- https://consolemods.org/wiki/PS3:Getting_Started
- https://consolemods.org/wiki/PS3:Installing_CFW
- https://consolemods.org/wiki/PS3:PS3_Toolset
- https://www.psx-place.com/resources/ps3xploit-flash-writer-4-93-hfw-req.1691/
- https://consolemods.org/wiki/PS3:Firmwares

**Si tu modelo es CECH-30xx o Super Slim, no uses esta ruta: abre la guía HEN.**
