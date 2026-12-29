#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

required=(
  README.md
  README.en.md
  docs/MATRIZ-DE-CASUISTICAS.md
  docs/MATRIZ-MODELOS-CECH.md
  docs/LIBERACION-PUP.md
  docs/RUTA-HEN.md
  docs/FICHA-ARRANQUE-RAPIDO.md
  RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md
  RUTA_A_FIRMWARE_355_O_ANTERIOR/LIBERACION/README.md
  RUTA_B_FIRMWARE_SUPERIOR_A_355/README.md
  RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/README.md
  RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/3.56-4.91/README.md
  RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/4.92/README.md
  RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/4.93/README.md
  RUTA_C_HEN_MODELOS_NO_COMPATIBLES/README.md
  RUTA_C_HEN_MODELOS_NO_COMPATIBLES/LIBERACION/README.md
  CASOS/LECTOR-BD-AVERIADO.md
  CASOS/NO-HAY-MANDO-USB.md
  CASOS/CONSOLA-EN-CFW-O-HEN.md
  CASOS/RECUPERACION-Y-ERRORES.md
  scripts/build-kit.sh
  CONTRIBUTING.md
  docs/en/MODEL-MATRIX.md
  docs/en/CFW-ROUTES.md
  docs/en/HEN-ROUTE.md
  docs/en/SAFETY.md
)
for file in "${required[@]}"; do
  if [[ ! -s "$file" ]]; then
    echo "Missing or empty required file: $file" >&2
    exit 1
  fi
done

bash -n scripts/build-kit.sh
grep -q '4.93.1 CEX' RUTA_C_HEN_MODELOS_NO_COMPATIBLES/LIBERACION/README.md
grep -q 'Flash Writer' RUTA_B_FIRMWARE_SUPERIOR_A_355/LIBERACION/README.md
grep -q '3.55 o inferior' RUTA_A_FIRMWARE_355_O_ANTERIOR/README.md
grep -q 'NoBD' CASOS/LECTOR-BD-AVERIADO.md

echo "Repository structure and shell syntax: OK"
