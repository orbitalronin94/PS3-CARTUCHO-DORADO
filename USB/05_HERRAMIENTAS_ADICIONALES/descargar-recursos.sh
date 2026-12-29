#!/usr/bin/env sh
set -eu

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/.." && pwd)
mkdir -p "$HERE/FLASH_WRITER_493"

need() { command -v "$1" >/dev/null 2>&1 || { echo "Falta $1" >&2; exit 1; }; }
need curl
need sha256sum
need unzip

fetch_size() {
  url="$1"; file="$2"; expected_size="$3"
  echo "Descargando $(basename "$file")..."
  curl --fail --location --retry 3 --retry-delay 2 "$url" --output "$file"
  test -s "$file"
  actual_size=$(wc -c < "$file" | tr -d ' ')
  if [ "$actual_size" != "$expected_size" ]; then
    echo "ERROR: tamaño inesperado para $file: $actual_size (esperado $expected_size)" >&2
    exit 1
  fi
}

# Upstream commits are pinned so the files do not silently follow a moving branch.
HEN_COMMIT="a8c849edf7d81617931d28151fe2ef4cb959ea0f"
PYPS3_COMMIT="43d5f961708923ea547a1c69560741524415126d"
FLASH_COMMIT="a4231d5c2527c0cc31336bf6756bf252a12d7320"

fetch_size "https://raw.githubusercontent.com/PS3Xploit/PS3HEN/$HEN_COMMIT/html/hen_installer/offline_local/offline.zip" "$HERE/PS3HEN_offline.zip" "935941"
unzip -t "$HERE/PS3HEN_offline.zip" >/dev/null

fetch_size "https://raw.githubusercontent.com/littlebalup/PyPS3tools/$PYPS3_COMMIT/PyPS3checker-standalone-package_2026-16-04_235203.zip" "$HERE/PyPS3checker-standalone.zip" "2700333"
unzip -t "$HERE/PyPS3checker-standalone.zip" >/dev/null

fetch_size "https://github.com/aldostools/IRISMAN/releases/download/4.91/IRISMAN_4.91.pkg" "$HERE/IRISMAN_4.91.pkg" "25537488"
# ManaGunZ Mod is a community fork designed for very large multi-system libraries.
# Its author tested it on Evilnat 4.93 CFW; HEN is not tested. It replaces the original ManaGunZ.
fetch_size "https://github.com/liquiddisc/ManaGunZ-Mod/releases/download/mod-build639/ManaGunZ_Mod_build639.pkg" "$HERE/ManaGunZ_Mod_build639.pkg" "209576480"
printf '%s  %s\n' "b09fbe68602dfcbd8d9ea0a4af3d449fe8af548242fdd3efc3c2e8f27d807192" "$HERE/ManaGunZ_Mod_build639.pkg" | sha256sum --check -

fetch_size "https://raw.githubusercontent.com/aldostools/flashwriter/$FLASH_COMMIT/minvercheck.zip" "$HERE/MinVerChk.zip" "6155"
unzip -t "$HERE/MinVerChk.zip" >/dev/null

fetch_size "https://raw.githubusercontent.com/aldostools/flashwriter/$FLASH_COMMIT/493/index.html" "$HERE/FLASH_WRITER_493/index.html" "62675"
fetch_size "https://raw.githubusercontent.com/aldostools/flashwriter/$FLASH_COMMIT/493/flash493.P3T" "$HERE/FLASH_WRITER_493/flash493.P3T" "3146784"
fetch_size "https://raw.githubusercontent.com/aldostools/flashwriter/$FLASH_COMMIT/493/.htaccess" "$HERE/FLASH_WRITER_493/.htaccess" "37"

(
  cd "$HERE"
  sha256sum PS3HEN_offline.zip PyPS3checker-standalone.zip IRISMAN_4.91.pkg ManaGunZ_Mod_build639.pkg MinVerChk.zip FLASH_WRITER_493/index.html FLASH_WRITER_493/flash493.P3T FLASH_WRITER_493/.htaccess > SHA256SUMS.local.txt
)

echo
echo "Descargas completadas. SHA-256 locales guardados en SHA256SUMS.local.txt"
echo "Nota: hashes locales no publicados por upstream no son firmas del desarrollador."
