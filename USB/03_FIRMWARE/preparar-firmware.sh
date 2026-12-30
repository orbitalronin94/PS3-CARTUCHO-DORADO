#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HFW="$HERE/HFW_4.93.1_PS3UPDAT.PUP"
URL="https://www.ps3xploit.me/firmware/hfw/HFW_4.93.1_PS3UPDAT.PUP"
EXPECTED_MD5="D5B1F953972D0FBBBA5981181D5DD086"

command -v curl >/dev/null || { echo "Falta curl" >&2; exit 1; }
command -v md5sum >/dev/null || { echo "Falta md5sum" >&2; exit 1; }

echo "Descargando HFW 4.93.1 desde PS3Xploit..."
curl --fail --location --retry 3 --retry-delay 2 "$URL" --output "$HFW"
ACTUAL_MD5="$(md5sum "$HFW" | awk '{print toupper($1)}')"
if [[ "$ACTUAL_MD5" != "$EXPECTED_MD5" ]]; then
  echo "ERROR: MD5 HFW no coincide." >&2
  echo "Esperado: $EXPECTED_MD5" >&2
  echo "Obtenido: $ACTUAL_MD5" >&2
  rm -f "$HFW"
  exit 1
fi

echo "HFW 4.93.1 verificado: $ACTUAL_MD5"
echo
echo "El CFW Evilnat 4.93 CEX estándar no se descarga automáticamente."
echo "Descárgalo desde la carpeta oficial de Evilnat indicada en"
echo "PREPARAR-FIRMWARE-CECHG04.md y comprueba el hash publicado para"
echo "la variante CEX estándar exacta. No uses hashes de CEX estándar, PEX ni otras variantes."
