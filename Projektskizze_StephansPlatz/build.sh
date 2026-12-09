#!/usr/bin/env bash
# Kompiliert Projektskizze_Stephansplatz.tex (inkl. BibTeX) nach build/
# und kopiert das fertige PDF in den Projektordner.
#   ./build.sh          normal bauen
#   ./build.sh clean    Hilfsdateien in build/ löschen und neu bauen
set -euo pipefail

cd "$(dirname "$0")"
DOC=Projektskizze_Stephansplatz

if [[ "${1:-}" == "clean" ]]; then
  latexmk -C -outdir=build "$DOC.tex"
fi

if latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build "$DOC.tex" > build/run.txt 2>&1; then
  cp "build/$DOC.pdf" .
  echo "Fertig: $(pwd)/$DOC.pdf"
else
  echo "Fehler beim Kompilieren. Auszug aus build/$DOC.log:" >&2
  grep -A3 '^!' "build/$DOC.log" >&2 || tail -n 20 build/run.txt >&2
  exit 1
fi
