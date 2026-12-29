#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAGE="$ROOT/dist/PS3_CARTUCHO_DORADO"
PKG_DIR="$STAGE/04_PKGS"
DB_DIR="$STAGE/02_PKGI_DATABASE"
mkdir -p "$PKG_DIR" "$DB_DIR"

fetch() {
  local url="$1" out="$2" expected_size="$3"
  echo "Downloading $out"
  curl --fail --location --retry 3 --retry-delay 2 "$url" --output "$PKG_DIR/$out"
  test -s "$PKG_DIR/$out"
  local actual_size
  actual_size="$(stat -c%s "$PKG_DIR/$out")"
  if [[ "$actual_size" != "$expected_size" ]]; then
    echo "ERROR: unexpected size for $out (expected $expected_size, got $actual_size)" >&2
    exit 1
  fi
}

# Pinned upstream GitHub release assets. Do not silently follow "latest".
fetch "https://github.com/bucanero/pkgi-ps3/releases/download/v1.5.0/pkgi-ps3.pkg" "pkgi-ps3_v1.5.0.pkg" "1945584"
fetch "https://github.com/aldostools/webMAN-MOD/releases/download/1.47.50/webMAN_MOD_1.47.50_Installer.pkg" "webMAN_MOD_1.47.50_Installer.pkg" "15236192"
fetch "https://github.com/bucanero/apollo-ps3/releases/download/v2.5.0/apollo-ps3.pkg" "apollo-ps3_v2.5.0.pkg" "6590080"

cp "$ROOT/README.md" "$STAGE/README.md"
cp -R "$ROOT/docs" "$STAGE/docs"
cp "$ROOT/README.en.md" "$STAGE/README.en.md"
cp "$ROOT/LICENSE" "$STAGE/LICENSE"
cp "$ROOT/CONTRIBUTING.md" "$STAGE/CONTRIBUTING.md"
cp -R "$ROOT/RUTA_A_FIRMWARE_355_O_ANTERIOR" "$STAGE/RUTA_A_FIRMWARE_355_O_ANTERIOR"
cp -R "$ROOT/RUTA_B_FIRMWARE_SUPERIOR_A_355" "$STAGE/RUTA_B_FIRMWARE_SUPERIOR_A_355"
cp -R "$ROOT/RUTA_C_HEN_MODELOS_NO_COMPATIBLES" "$STAGE/RUTA_C_HEN_MODELOS_NO_COMPATIBLES"
cp -R "$ROOT/CASOS" "$STAGE/CASOS"
cp "$ROOT/docs/MATRIZ-DE-CASUISTICAS.md" "$STAGE/docs/"
cp "$ROOT/docs/MATRIZ-MODELOS-CECH.md" "$STAGE/docs/"
cp "$ROOT/docs/LIBERACION-PUP.md" "$STAGE/docs/"

# Build a tiny PKGi application catalogue containing only the three PKGs
# bundled in this kit. Empty contentid/rap fields are permitted by PKGi's
# documented default CSV format; URLs point to the projects' official Releases.
PKGI_DB="$DB_DIR/pkgi_apps.txt"
: > "$PKGI_DB"
add_db_entry() {
  local name="$1" desc="$2" file="$3" url="$4"
  local size hash
  size="$(stat -c%s "$PKG_DIR/$file")"
  hash="$(sha256sum "$PKG_DIR/$file" | awk '{print toupper($1)}')"
  printf ',8,%s,%s,,%s,%s,%s\n' "$name" "$desc" "$url" "$size" "$hash" >> "$PKGI_DB"
}
add_db_entry "PKGi PS3 v1.5.0" "Homebrew package downloader" "pkgi-ps3_v1.5.0.pkg" "https://github.com/bucanero/pkgi-ps3/releases/download/v1.5.0/pkgi-ps3.pkg"
add_db_entry "webMAN MOD 1.47.50" "PS3 system services and file manager plugin" "webMAN_MOD_1.47.50_Installer.pkg" "https://github.com/aldostools/webMAN-MOD/releases/download/1.47.50/webMAN_MOD_1.47.50_Installer.pkg"
add_db_entry "Apollo Save Tool 2.5.0" "Save game management homebrew" "apollo-ps3_v2.5.0.pkg" "https://github.com/bucanero/apollo-ps3/releases/download/v2.5.0/apollo-ps3.pkg"

cat > "$DB_DIR/README.txt" <<'EOF'
PKGi MINI CATALOGUE — LEGAL HOMEbrew ONLY
=========================================
pkgi_apps.txt contains three application entries, each pointing to the
corresponding official upstream GitHub Release asset. No commercial games,
DLC, RAP/RIF licenses or unofficial mirrors are listed.

Copy pkgi_apps.txt to:
  /dev_hdd0/game/NP00PKGI3/USRDIR/pkgi_apps.txt

The database uses PKGi's documented default CSV format:
contentid,type,name,description,rap,url,size,checksum

The contentid and rap fields are intentionally empty for these homebrew
applications. The package size and SHA-256 are generated from the exact
PKG files included in this same ZIP. Keep the entries and PKGs in sync
when updating versions. See docs/PKGI.md for setup and limitations.
EOF

(
  cd "$STAGE"
  find 04_PKGS -maxdepth 1 -type f -name '*.pkg' -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS.txt
  {
    echo "CARTUCHO DORADO — MANIFEST DE BINARIOS"
    echo "Generado UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo
    echo "PKG descargados de Releases oficiales y fijados a versiones concretas."
    echo "Los SHA-256 identifican exactamente los archivos incluidos en este ZIP."
    echo "No sustituyen una firma criptográfica del desarrollador."
    echo
    cat SHA256SUMS.txt
  } > MANIFEST_BINARIOS.txt
)

cd "$ROOT/dist"
zip -qr "$ROOT/PS3_CARTUCHO_DORADO_FULL.zip" "PS3_CARTUCHO_DORADO"
# Standalone route archives: each includes its own docs, cases and release manifest.
zip -qr "$ROOT/PS3_CARTUCHO_DORADO_RUTA_A.zip" "PS3_CARTUCHO_DORADO/RUTA_A_FIRMWARE_355_O_ANTERIOR" "PS3_CARTUCHO_DORADO/CASOS" "PS3_CARTUCHO_DORADO/docs" "PS3_CARTUCHO_DORADO/README.md" "PS3_CARTUCHO_DORADO/README.en.md" "PS3_CARTUCHO_DORADO/04_PKGS" "PS3_CARTUCHO_DORADO/02_PKGI_DATABASE"
zip -qr "$ROOT/PS3_CARTUCHO_DORADO_RUTA_B.zip" "PS3_CARTUCHO_DORADO/RUTA_B_FIRMWARE_SUPERIOR_A_355" "PS3_CARTUCHO_DORADO/CASOS" "PS3_CARTUCHO_DORADO/docs" "PS3_CARTUCHO_DORADO/README.md" "PS3_CARTUCHO_DORADO/README.en.md" "PS3_CARTUCHO_DORADO/04_PKGS" "PS3_CARTUCHO_DORADO/02_PKGI_DATABASE"
zip -qr "$ROOT/PS3_CARTUCHO_DORADO_RUTA_C_HEN.zip" "PS3_CARTUCHO_DORADO/RUTA_C_HEN_MODELOS_NO_COMPATIBLES" "PS3_CARTUCHO_DORADO/CASOS" "PS3_CARTUCHO_DORADO/docs" "PS3_CARTUCHO_DORADO/README.md" "PS3_CARTUCHO_DORADO/README.en.md" "PS3_CARTUCHO_DORADO/04_PKGS" "PS3_CARTUCHO_DORADO/02_PKGI_DATABASE"
(cd "$ROOT" && sha256sum "PS3_CARTUCHO_DORADO_FULL.zip" "PS3_CARTUCHO_DORADO_RUTA_A.zip" "PS3_CARTUCHO_DORADO_RUTA_B.zip" "PS3_CARTUCHO_DORADO_RUTA_C_HEN.zip" > "PS3_CARTUCHO_DORADO_PACKAGES.sha256")
echo "Packages ready: full kit + Ruta A + Ruta B + Ruta C HEN"
