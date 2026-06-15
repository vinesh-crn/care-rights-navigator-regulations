#!/bin/bash
# Computes SHA-256 for every PDF in v1/pdfs/, in the form expected by
# v1/manifest.json. Run from the repo root after downloading the PDFs:
#   tools/compute-sha256.sh
#
# Then paste each hash into the matching snapshot's "sha256" field.

set -euo pipefail
cd "$(dirname "$0")/.."

shopt -s nullglob
pdfs=(v1/pdfs/*.pdf)

if [ ${#pdfs[@]} -eq 0 ]; then
  echo "No PDFs found in v1/pdfs/. Download the official PDFs there first."
  exit 1
fi

for pdf in "${pdfs[@]}"; do
  hash=$(shasum -a 256 "$pdf" | awk '{print $1}')
  printf "%s  %s\n" "$hash" "$(basename "$pdf")"
done
