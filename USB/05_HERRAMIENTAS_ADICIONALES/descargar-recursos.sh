#!/usr/bin/env sh
set -eu
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
mkdir -p "$HERE/FLASH_WRITER_493"
need() { command -v "$1" >/dev/null 2>&1 || { echo "Falta $1" >&2; exit 1; }; }
need curl; need sha256sum; need unzip; need git
fetch_size() {
  url="$1"; file="$2"; expected_size="$3"
  echo "Descargando $(basename "$file")..."
  curl --fail --location --retry 3 --retry-delay 2 "$url" --output "$file"
  test -s "$file"
  actual_size=$(wc -c < "$file" | tr -d ' ')
  if [ "$actual_size" != "$expected_size" ]; then echo "Tamaño inesperado: $file ($actual_size; esperado $expected_size)" >&2; exit 1; fi
}
verify_git_blob() {
  file="$1"; expected="$2"; actual=$(git hash-object "$file")
  test "$actual" = "$expected" || { echo "Git blob SHA incorrecto: $file" >&2; exit 1; }
}
FLASH_COMMIT="a167c406d059e168bbdb70a067a5fe35b84bcb19"
PYPS3_COMMIT="43d5f961708923ea547a1c69560741524415126d"
fetch_size "https://raw.githubusercontent.com/littlebalup/PyPS3tools/$PYPS3_COMMIT/PyPS3checker-standalone-package_2026-16-04_235203.zip" "$HERE/PyPS3checker-standalone.zip" "2700333"
unzip -t "$HERE/PyPS3checker-standalone.zip" >/dev/null
fetch_size "https://github.com/aldostools/IRISMAN/releases/download/4.91/IRISMAN_4.91.pkg" "$HERE/IRISMAN_4.91.pkg" "25537488"
fetch_size "https://github.com/liquiddisc/ManaGunZ-Mod/releases/download/mod-build639/ManaGunZ_Mod_build639.pkg" "$HERE/ManaGunZ_Mod_build639.pkg" "209576480"
printf '%s  %s\n' "b09fbe68602dfcbd8d9ea0a4af3d449fe8af548242fdd3efc3c2e8f27d807192" "$HERE/ManaGunZ_Mod_build639.pkg" | sha256sum --check -
fetch_size "https://github.com/crystalct/RetroArch_PSX_CE/releases/download/v0.4-beta/RetroArch_Psx-Place_Community_Edition_beta04-20220207.pkg" "$HERE/RetroArch_PSX_CE_beta04.pkg" "238309968"
fetch_size "https://raw.githubusercontent.com/xXEvilnatXx/flash-writer/$FLASH_COMMIT/index.html" "$HERE/FLASH_WRITER_493/index.html" "62675"
verify_git_blob "$HERE/FLASH_WRITER_493/index.html" "efe65c1d35070ceea368004c2f8f55d88aa5f31b"
fetch_size "https://raw.githubusercontent.com/xXEvilnatXx/flash-writer/$FLASH_COMMIT/flash493.P3T" "$HERE/FLASH_WRITER_493/flash493.P3T" "3146784"
verify_git_blob "$HERE/FLASH_WRITER_493/flash493.P3T" "80b4af4689a7cc19e8d069cba99f6df8f8149d0a"
printf 'AddType application/octet-stream .P3T\n' > "$HERE/FLASH_WRITER_493/.htaccess"
cat > "$HERE/FLASH_WRITER_493/SOURCE.txt" <<EOF
PS3Xploit Flash Writer 4.93
Upstream: https://github.com/xXEvilnatXx/flash-writer
Pinned commit: $FLASH_COMMIT
index.html Git blob: efe65c1d35070ceea368004c2f8f55d88aa5f31b
flash493.P3T Git blob: 80b4af4689a7cc19e8d069cba99f6df8f8149d0a
Use only with HFW 4.93.1 and current official instructions.
CECHG04: select NAND, never NOR. Do not mix writer versions.
EOF
(cd "$HERE" && sha256sum PyPS3checker-standalone.zip IRISMAN_4.91.pkg ManaGunZ_Mod_build639.pkg RetroArch_PSX_CE_beta04.pkg FLASH_WRITER_493/index.html FLASH_WRITER_493/flash493.P3T FLASH_WRITER_493/.htaccess > SHA256SUMS.local.txt)
echo "Recursos descargados; hashes locales en SHA256SUMS.local.txt."
echo "IRISMAN 4.91 y RetroArch beta04 son antiguos/opcionales: no instalarlos en 4.93 sin confirmar compatibilidad."
