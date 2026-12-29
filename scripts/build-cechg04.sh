#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="PS3_CARTUCHO_DORADO_CECHG04_COMPLETO"
STAGE="$ROOT/dist/$NAME"
OUT="$ROOT/dist/$NAME.zip"

rm -rf "$STAGE" "$OUT"
mkdir -p "$STAGE"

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
Este paquete es documentación y enlaces de fuentes originales. No contiene PUP,
CFW/HFW, dumps NAND, claves, juegos comerciales, DLC ni licencias RAP/RIF.
No instala ni modifica la consola por sí solo. Los enlaces y métodos pueden
cambiar: comprueba la fuente del desarrollador antes de descargar o ejecutar.

Las aplicaciones de terceros y sus catálogos/contenidos externos conservan sus
propias licencias. Cartucho Dorado no opera ni audita servicios de terceros y
no garantiza la licencia, seguridad o procedencia de archivos externos.

Empieza por docs/modelos/CECHG04.md y después sigue solo la ruta correspondiente
a tu firmware exacto. Si hay discrepancias o dudas, detente.
EOF

cat > "$STAGE/MANIFEST-PAQUETE.txt" <<EOF
Paquete: $NAME
Generado UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)
Tipo: documentación y enlaces; no contiene firmware ni juegos.
Modelo de referencia: PlayStation 3 FAT CECHG04 (NAND).
Incluye: rutas A/B/C, guías por firmware, documentos generales y casos.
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
