#!/usr/bin/env sh
set -eu
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
echo "== Aplicaciones homebrew base =="
sh "$HERE/04_APLICACIONES/descargar-homebrew.sh"
echo
echo "== Herramientas adicionales y recursos offline =="
sh "$HERE/05_HERRAMIENTAS_ADICIONALES/descargar-recursos.sh"
echo
echo "Kit descargado. Copia la carpeta USB completa al pendrive."
