#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$ROOT/dist/PS3_CARTUCHO_DORADO"
PKG_DIR="$STAGE/04_PKGS"
mkdir -p "$PKG_DIR"

fetch() {
  local url="$1" out="$2"
  echo "Downloading $out"
  curl --fail --location --retry 3 --retry-delay 2 "$url" --output "$PKG_DIR/$out"
  test -s "$PKG_DIR/$out"
}

# Pinned upstream GitHub release assets. Do not silently follow "latest".
fetch "https://github.com/bucanero/pkgi-ps3/releases/download/v1.5.0/pkgi-ps3.pkg" "pkgi-ps3_v1.5.0.pkg"
fetch "https://github.com/aldostools/webMAN-MOD/releases/download/1.47.50/webMAN_MOD_1.47.50_Installer.pkg" "webMAN_MOD_1.47.50_Installer.pkg"
fetch "https://github.com/bucanero/apollo-ps3/releases/download/v2.5.0/apollo-ps3.pkg" "apollo-ps3_v2.5.0.pkg"

cp -R "$ROOT/README.md" "$STAGE/README.md"
cp -R "$ROOT/docs" "$STAGE/docs"
cp -R "$ROOT/LICENSE" "$STAGE/LICENSE"

(
  cd "$STAGE"
  find 04_PKGS -maxdepth 1 -type f -name '*.pkg' -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS.txt
  {
    echo "CARTUCHO DORADO — MANIFEST DE BINARIOS"
    echo "Generado UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo
    echo "Los PKG se descargan de Releases oficiales y se fijan a versiones concretas."
    echo "Los SHA-256 siguientes identifican exactamente los archivos incluidos en este ZIP."
    echo "No sustituyen una firma criptográfica del desarrollador."
    echo
    cat SHA256SUMS.txt
  } > MANIFEST_BINARIOS.txt
)

cd "$ROOT/dist"
zip -qr "$ROOT/PS3_CARTUCHO_DORADO_FULL.zip" "PS3_CARTUCHO_DORADO"
sha256sum "$ROOT/PS3_CARTUCHO_DORADO_FULL.zip" > "$ROOT/PS3_CARTUCHO_DORADO_FULL.zip.sha256"
echo "Package ready: $ROOT/PS3_CARTUCHO_DORADO_FULL.zip"
