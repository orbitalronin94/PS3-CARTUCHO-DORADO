#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HFW="$HERE/HFW_4.93.1_PS3UPDAT.PUP"
CFW="$HERE/EVILNAT_4.93_CEX_STANDARD.PUP"
HFW_URL="https://www.ps3xploit.me/firmware/hfw/HFW_4.93.1_PS3UPDAT.PUP"
CFW_URL="https://archive.midnightchannel.net/SonyPS/Firmware/index.php/info/download/9d7f3830fb3082febf303bd0ce2f17c9/download/d3af31ce6bdbc6790a5504cf8b3da1b2/EVILNAT_CRC%5B484E0968%5D_FW%5Bv4.93_Evilnat_%5BCEX%5D%5D_PS3UPDAT.PUP"
HFW_MD5="D5B1F953972D0FBBBA5981181D5DD086"
CFW_MD5="D3AF31CE6BDBC6790A5504CF8B3DA1B2"

command -v curl >/dev/null || { echo "Falta curl" >&2; exit 1; }
command -v md5sum >/dev/null || { echo "Falta md5sum" >&2; exit 1; }

verify_md5() {
  local file="$1" expected="$2" label="$3" actual
  actual="$(md5sum "$file" | awk '{print toupper($1)}')"
  if [[ "$actual" != "$expected" ]]; then
    echo "ERROR: MD5 $label no coincide." >&2
    echo "Esperado: $expected" >&2
    echo "Obtenido: $actual" >&2
    rm -f "$file"
    return 1
  fi
  echo "$label verificado: $actual"
}

echo "Descargando HFW 4.93.1 desde PS3Xploit..."
curl --fail --location --retry 3 --retry-delay 2 "$HFW_URL" --output "$HFW"
verify_md5 "$HFW" "$HFW_MD5" "HFW 4.93.1"

echo "Descargando Evilnat 4.93 CEX estándar..."
curl --fail --location --retry 3 --retry-delay 2 "$CFW_URL" --output "$CFW"
verify_md5 "$CFW" "$CFW_MD5" "Evilnat 4.93 CEX estándar"

echo "Los dos PUP están preparados. No los renombres simultáneamente a PS3UPDAT.PUP."
