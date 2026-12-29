#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="PS3_CARTUCHO_DORADO_CECHG04_COMPLETO"
STAGE="$ROOT/dist/$NAME"
OUT="$ROOT/dist/$NAME.zip"

rm -rf "$STAGE" "$OUT"
mkdir -p "$STAGE/04_PKGS"

copy_path() {
  local p="$1"
  if [[ -e "$ROOT/$p" ]]; then
    mkdir -p "$STAGE/$(dirname "$p")"
    cp -a "$ROOT/$p" "$STAGE/$p"
  else
    echo "ERROR: falta contenido requerido: $p" >&2
    exit 1
  fi
}


# Real homebrew installer packages, fetched from pinned upstream Releases.
# SHA-256 values are the digests published by GitHub's Release API on 2026-12-29.
download_pkg() {
  local url="$1" file="$2" expected="$3"
  echo "Downloading official upstream asset: $file"
  curl --fail --location --retry 3 --retry-delay 2 "$url" --output "$STAGE/04_PKGS/$file"
  test -s "$STAGE/04_PKGS/$file"
  echo "$expected  $STAGE/04_PKGS/$file" | sha256sum --check --status || {
    echo "ERROR: SHA-256 mismatch for $file" >&2
    exit 1
  }
}
download_pkg "https://github.com/bucanero/pkgi-ps3/releases/download/v1.5.0/pkgi-ps3.pkg" "pkgi-ps3_v1.5.0.pkg" "6df193ab7d8ab3e907e6ccaba4a29e8236639a48171b4f63a1629d876a4f88c1"
download_pkg "https://github.com/aldostools/webMAN-MOD/releases/download/1.47.50/webMAN_MOD_1.47.50_Installer.pkg" "webMAN_MOD_1.47.50_Installer.pkg" "fa6ecc561bebd666555828fabcab4c6443790c57ef69b0c970a60c2ce787b995"
download_pkg "https://github.com/bucanero/apollo-ps3/releases/download/v2.5.0/apollo-ps3.pkg" "apollo-ps3_v2.5.0.pkg" "3a60f9e13974a161039d46a29439fe54059b9c92227aadebf224331a72bd3be9"

cat > "$STAGE/04_PKGS/LEEME.txt" <<'EOF'
INSTALADORES HOMEBREW INCLUIDOS
===============================
pkgi-ps3_v1.5.0.pkg — PKGi PS3, upstream buc anero/pkgi-ps3, GPL-3.0.
webMAN_MOD_1.47.50_Installer.pkg — webMAN MOD, upstream aldostools/webMAN-MOD.
apollo-ps3_v2.5.0.pkg — Apollo Save Tool, upstream bucanero/apollo-ps3, GPL-3.0.

Los archivos se descargan desde Releases oficiales fijadas a versiones concretas.
Sus SHA-256 se verifican durante la compilación. Consulta cada proyecto para
licencia, compatibilidad y notas de versión. No instales todo indiscriminadamente:
elige según CFW/HEN y el estado de tu consola. No se incluyen catálogos de juegos,
juegos comerciales, DLC, RAP/RIF ni firmware Sony.
EOF

(
  cd "$STAGE/04_PKGS"
  sha256sum *.pkg > SHA256SUMS.txt
)

# Root documents
for p in README.md README.en.md LICENSE CONTRIBUTING.md; do copy_path "$p"; done

# All route families: this single archive contains every CECHG04 firmware branch,
# plus HEN as a documented alternative, not a forced installation.
for p in docs RUTA_A_FIRMWARE_355_O_ANTERIOR RUTA_B_FIRMWARE_SUPERIOR_A_355 RUTA_C_HEN_MODELOS_NO_COMPATIBLES CASOS; do copy_path "$p"; done
copy_path "docs/modelos/CECHG04.md"
copy_path "scripts/check-repo.sh"

cat > "$STAGE/EMPEZAR-AQUI.md" <<'EOF'
CARTUCHO DORADO — PAQUETE COMPLETO CECHG04
==========================================

Este ZIP reúne en un solo paquete la documentación para CECHG04:
- Ruta A: CFW directo si el firmware instalado es 3.55 o inferior.
- Ruta B: rutas CFW por rangos superiores, incluidas las guías 4.92 y 4.93.
- Ruta C: HEN como alternativa documentada.
- NAND: respaldo, validación y recuperación.
- Diagnóstico del lector Blu-ray y advertencias NoBD.
- Casos de mando, recuperación, firmware y homebrew.
- Catálogo general para identificar otras PS3.

ANTES DE HACER NADA
1. Confirma que la consola es CECHG04 y que la placa no ha sido sustituida.
2. Confirma el firmware instalado en Información del sistema.
3. No confundas firmware instalado con MinVerChk.
4. Confirma NAND; CECHG04 es NAND, no NOR.
5. Prepara y valida un dump completo antes de escribir la flash.
6. Resuelve el acceso a Recovery/Safe Mode y consigue un mando USB funcional.
7. Diagnostica la avería del lector: una lente rota no implica NoBD.

IMPORTANTE
Este paquete incluye tres instaladores homebrew descargados de sus Releases oficiales
(PKGi PS3, webMAN MOD y Apollo Save Tool), con versiones fijadas y SHA-256 verificados.
También contiene documentación y enlaces. No contiene PUP, CFW/HFW, dumps NAND,
claves, juegos comerciales, DLC ni licencias RAP/RIF. No instala ni modifica la
consola por sí solo. Comprueba compatibilidad y notas de cada proyecto antes de instalar.

Las aplicaciones de terceros y sus catálogos/contenidos externos conservan sus
propias licencias. Cartucho Dorado no opera ni audita servicios de terceros y
no garantiza la licencia, seguridad o procedencia de archivos externos.

Empieza por docs/modelos/CECHG04.md y después sigue solo la ruta correspondiente
a tu firmware exacto. Si hay discrepancias o dudas, detente.
EOF

cat > "$STAGE/MANIFEST-PAQUETE.txt" <<EOF
Paquete: $NAME
Generado UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)
Tipo: documentación + tres PKG homebrew oficiales; no contiene firmware ni juegos.
Modelo de referencia: PlayStation 3 FAT CECHG04 (NAND).
Incluye: rutas A/B/C, guías por firmware, documentos generales, casos y 3 PKG homebrew con SHA-256.
EOF

(
  cd "$STAGE"
  find . -type f -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS-INTERNO.txt
)
mkdir -p "$ROOT/dist"
(
  cd "$ROOT/dist"
  zip -qr "$OUT" "$NAME"
  zip -T "$OUT"
  sha256sum "$NAME.zip" > "$NAME.zip.sha256"
)
echo "PACKAGE=$OUT"
echo "CHECKSUM=$ROOT/dist/$NAME.zip.sha256"
