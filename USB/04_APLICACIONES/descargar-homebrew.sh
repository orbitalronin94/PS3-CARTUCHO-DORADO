#!/usr/bin/env sh
set -eu

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$HERE"

download_check() {
  url="$1"
  file="$2"
  expected="$3"
  echo "Descargando $file desde su Release oficial..."
  curl --fail --location --retry 3 --retry-delay 2 "$url" --output "$file"
  test -s "$file"
  printf '%s  %s\n' "$expected" "$file" | sha256sum --check -
}

download_check \
  "https://github.com/bucanero/pkgi-ps3/releases/download/v1.5.0/pkgi-ps3.pkg" \
  "pkgi-ps3_v1.5.0.pkg" \
  "6df193ab7d8ab3e907e6ccaba4a29e8236639a48171b4f63a1629d876a4f88c1"

download_check \
  "https://github.com/aldostools/webMAN-MOD/releases/download/1.47.50/webMAN_MOD_1.47.50_Installer.pkg" \
  "webMAN_MOD_1.47.50_Installer.pkg" \
  "fa6ecc561bebd666555828fabcab4c6443790c57ef69b0c970a60c2ce787b995"

download_check \
  "https://github.com/bucanero/apollo-ps3/releases/download/v2.5.0/apollo-ps3.pkg" \
  "apollo-ps3_v2.5.0.pkg" \
  "3a60f9e13974a161039d46a29439fe54059b9c92227aadebf224331a72bd3be9"

sha256sum ./*.pkg > SHA256SUMS.txt
echo "Descargas verificadas. Revisa LEEME.txt y la compatibilidad antes de instalar."
