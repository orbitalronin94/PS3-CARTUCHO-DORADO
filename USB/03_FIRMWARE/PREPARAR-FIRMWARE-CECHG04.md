# Preparación de firmware — CECHG04 / OFW 4.46

El workflow del kit descarga ambos PUP al compilar el artefacto y comprueba sus MD5. La PS3 no necesita conectarse a Internet durante el proceso.

## HFW 4.93.1

- Descarga directa publicada por PS3Xploit: https://www.ps3xploit.me/firmware/hfw/HFW_4.93.1_PS3UPDAT.PUP
- Nombre local recomendado: `HFW_4.93.1_PS3UPDAT.PUP`
- MD5 publicado por el autor del release: `D5B1F953972D0FBBBA5981181D5DD086`
- El paquete incluye `preparar-firmware.sh` para descargarlo y verificarlo.

## Evilnat 4.93 CEX estándar

- Fuente de distribución del desarrollador Evilnat: https://mega.nz/folder/JN9lSbZD#lTipeQNvQBQXvP5vDFj7ZQ/folder/YUcTxboL
- Página de release y descripción: https://www.psx-place.com/resources/4-93-evilnat-cobra-8-5.1479/
- En la carpeta del desarrollador, selecciona exclusivamente **CEX estándar**: no PEX, no D-PEX, no NoBD, no NoBT y no OC.
- Renombra la copia local como `EVILNAT_4.93_CEX_STANDARD.PUP`.

**No se incorpora el PUP CFW al artefacto de GitHub:** el proyecto no redistribuye firmware de terceros. La página del desarrollador enlaza la carpeta MEGA CEX, pero no publica en su ficha un MD5 verificable por variante. No se debe inventar ni reutilizar un hash de otra variante. Antes de instalar, comprobaremos el archivo descargado y su procedencia exacta.

## Ubicación de los archivos

Después de descargarlos, guarda ambos en esta carpeta del USB:

- `03_FIRMWARE/HFW_4.93.1_PS3UPDAT.PUP`
- `03_FIRMWARE/EVILNAT_4.93_CEX_STANDARD.PUP`

Para instalar, copia solo el PUP correspondiente a `PS3/UPDATE/PS3UPDAT.PUP` en la fase indicada. Nunca dejes los dos con ese nombre a la vez.

## Variante seleccionada

Usar CEX estándar. El usuario confirma que la placa lógica Blu-ray funciona; el fallo conocido afecta al mecanismo de expulsión y al láser. NoBD queda descartado.
