# Preparación de firmware — CECHG04 / OFW 4.46

Este documento evita que el USB se presente como completo cuando no contiene los PUP.

## HFW 4.93.1

- Descarga directa publicada por PS3Xploit: https://www.ps3xploit.me/firmware/hfw/HFW_4.93.1_PS3UPDAT.PUP
- Nombre local recomendado: `HFW_4.93.1_PS3UPDAT.PUP`
- MD5 publicado por el autor del release: `D5B1F953972D0FBBBA5981181D5DD086`
- El paquete incluye `preparar-firmware.sh` para descargarlo y verificarlo.

## Evilnat 4.93 CEX NoBD

- Fuente de distribución del desarrollador Evilnat: https://mega.nz/folder/JN9lSbZD#lTipeQNvQBQXvP5vDFj7ZQ/folder/YUcTxboL
- Página de release y descripción: https://www.psx-place.com/resources/4-93-evilnat-cobra-8-5.1479/
- En la carpeta del desarrollador, selecciona exclusivamente **CEX NoBD**: no PEX, no D-PEX, no NoBT, no NoBD+NoBT y no OC.
- Renombra la copia local como `EVILNAT_4.93_CEX_NoBD.PUP`.

**No se incorpora el PUP CFW al artefacto de GitHub:** el proyecto no redistribuye firmware de terceros y no dispone de un hash del binario NoBD CEX publicado directamente por Evilnat que permita automatizar una validación fiable. No se debe inventar ni reutilizar el hash de otra variante. Comprueba el MD5 que acompañe al archivo en la distribución original; si no aparece un hash verificable para esa variante, no instales ese PUP.

## Ubicación de los archivos

Después de descargarlos, guarda ambos en esta carpeta del USB:

- `03_FIRMWARE/HFW_4.93.1_PS3UPDAT.PUP`
- `03_FIRMWARE/EVILNAT_4.93_CEX_NoBD.PUP`

Para instalar, copia solo el PUP correspondiente a `PS3/UPDATE/PS3UPDAT.PUP` en la fase indicada. Nunca dejes los dos con ese nombre a la vez.

## Advertencia sobre NoBD

Que el mecanismo no acepte discos no demuestra que la controladora Blu-ray esté averiada. NoBD desactiva funciones Blu-ray y puede afectar otras funciones normales. Antes de elegirlo, conviene diagnosticar si el problema es solo mecánico o también de la placa/controladora Blu-ray.
