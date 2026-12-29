# Ruta A — archivo de liberación

## Perfil de esta ruta
Firmware actual 3.55 o inferior, consola retail CFW-compatible. En este caso se omite el exploit de parcheo de flash y se instala CFW como actualización normal, según la guía vigente.

## PUP previsto para el perfil retail CEX
- Familia de CFW de referencia: **Evilnat 4.93 Cobra 8.5 CEX**, variante retail.
- Fuente de referencia y descarga: https://consolemods.org/wiki/PS3:Firmwares
- Guía de instalación: https://consolemods.org/wiki/PS3:Installing_CFW
- NoBD/NoBT: **no seleccionar** salvo diagnóstico confirmado de placa lógica Blu-ray o Bluetooth averiada. Una lente que no lee discos no demuestra una avería de la placa lógica.
- D-PEX/DEX: no usar en consola retail CEX.

## Qué archivo se coloca en el USB
Extrae el PUP de la variante retail correcta y colócalo como:
`PS3/UPDATE/PS3UPDAT.PUP`

No se renombra ni instala un archivo hasta comprobar que corresponde al perfil exacto. No se incluye aquí un PUP descargado de un mirror no verificable.

## Verificación y límites
ConsoleMods lista Evilnat 4.93 Cobra 8.5 como firmware recomendado y enlaza las variantes CEX/PEX, NoBD y NoBT. La guía consultada no publica un SHA-256 verificable para el PUP 4.93; no inventamos uno. Contrasta el MD5/identidad del archivo con la fuente que lo distribuye y conserva el origen de descarga.

**Importante:** la ruta directa solo aplica si el firmware actual es realmente 3.55 o inferior y el modelo es CFW-compatible. Si el lector/controladora está averiado, detente y consulta `CASOS/LECTOR-BD-AVERIADO.md` antes de elegir una variante.
